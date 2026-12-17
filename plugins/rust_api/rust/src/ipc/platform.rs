use std::io;

use interprocess::local_socket::traits::Listener as _;
#[cfg(windows)]
use interprocess::local_socket::SendHalf;
use interprocess::local_socket::{Listener, ListenerOptions, RecvHalf, Stream};
#[cfg(windows)]
use std::io::{Read, Write};
#[cfg(unix)]
use std::os::unix::io::{AsFd, AsRawFd, FromRawFd, OwnedFd, RawFd};
#[cfg(unix)]
use std::path::Path;
#[cfg(windows)]
use std::{
    os::windows::io::{AsHandle, AsRawHandle, FromRawHandle, OwnedHandle},
    ptr,
};
#[cfg(windows)]
use windows_sys::Win32::{
    Foundation::{
        ERROR_BROKEN_PIPE, ERROR_IO_PENDING, ERROR_NO_DATA, ERROR_OPERATION_ABORTED,
        ERROR_PIPE_CONNECTED, ERROR_PIPE_NOT_CONNECTED, HANDLE, WAIT_FAILED, WAIT_OBJECT_0,
    },
    Storage::FileSystem::{ReadFile, WriteFile},
    System::{
        Pipes::ConnectNamedPipe,
        Threading::{CreateEventW, ResetEvent, SetEvent, WaitForMultipleObjects, INFINITE},
        IO::{CancelIoEx, GetOverlappedResult, OVERLAPPED},
    },
};

pub fn cleanup_socket(path: &str) -> io::Result<()> {
    #[cfg(unix)]
    {
        if Path::new(path).exists() {
            std::fs::remove_file(path)?;
        }
    }
    #[cfg(windows)]
    {
        let _ = path;
    }
    Ok(())
}

/// Linux carries an `fchmod` on the unbound socket over to the file `bind`
/// creates; other Unixes reject it and keep the chmod after `bind`.
pub fn restrict_listener_mode(options: ListenerOptions<'_>) -> ListenerOptions<'_> {
    #[cfg(target_os = "linux")]
    {
        use interprocess::os::unix::local_socket::ListenerOptionsExt as _;

        options.mode(0o600)
    }
    #[cfg(not(target_os = "linux"))]
    {
        options
    }
}

pub fn restrict_socket_to_owner(path: &str) -> io::Result<()> {
    #[cfg(unix)]
    {
        use std::os::unix::fs::PermissionsExt;

        std::fs::set_permissions(path, std::fs::Permissions::from_mode(0o600))?;
    }
    #[cfg(windows)]
    {
        let _ = path;
    }
    Ok(())
}

#[cfg(unix)]
pub fn authorize_peer(stream: &Stream) -> io::Result<()> {
    use interprocess::local_socket::traits::StreamCommon as _;

    let peer_uid = stream.peer_creds()?.euid().ok_or_else(|| {
        io::Error::new(
            io::ErrorKind::PermissionDenied,
            "peer user ID is unavailable",
        )
    })?;
    // SAFETY: geteuid() takes no arguments and cannot fail.
    let own_uid = unsafe { libc::geteuid() };
    if is_permitted_uid(peer_uid, own_uid) {
        return Ok(());
    }
    Err(io::Error::new(
        io::ErrorKind::PermissionDenied,
        format!("peer uid {peer_uid} is neither {own_uid} nor root"),
    ))
}

#[cfg(unix)]
fn is_permitted_uid(peer_uid: libc::uid_t, own_uid: libc::uid_t) -> bool {
    peer_uid == own_uid || peer_uid == 0
}

#[cfg(windows)]
pub fn authorize_peer(_stream: &Stream) -> io::Result<()> {
    Ok(())
}

#[cfg(windows)]
pub fn connected_payload(stream: &Stream) -> io::Result<Vec<u8>> {
    use interprocess::local_socket::traits::StreamCommon as _;

    let credentials = stream.peer_creds()?;
    let process_id = credentials.pid().ok_or_else(|| {
        io::Error::new(
            io::ErrorKind::PermissionDenied,
            "peer process ID is unavailable",
        )
    })?;
    Ok(process_id.to_le_bytes().to_vec())
}

#[cfg(not(windows))]
pub fn connected_payload(_stream: &Stream) -> io::Result<Vec<u8>> {
    Ok(Vec::new())
}

#[cfg(unix)]
pub struct Waker {
    read_fd: OwnedFd,
    write_fd: OwnedFd,
}

#[cfg(unix)]
impl Waker {
    pub fn new() -> io::Result<Self> {
        let mut fds = [-1_i32; 2];
        if unsafe { libc::pipe(fds.as_mut_ptr()) } != 0 {
            return Err(io::Error::last_os_error());
        }
        // SAFETY: pipe() just returned two fresh open file descriptors.
        let read_fd = unsafe { OwnedFd::from_raw_fd(fds[0]) };
        let write_fd = unsafe { OwnedFd::from_raw_fd(fds[1]) };
        set_fd_nonblocking_cloexec(read_fd.as_raw_fd())?;
        set_fd_nonblocking_cloexec(write_fd.as_raw_fd())?;
        Ok(Self { read_fd, write_fd })
    }

    pub fn wake(&self) {
        let byte = [1_u8; 1];
        loop {
            let rc = unsafe { libc::write(self.write_fd.as_raw_fd(), byte.as_ptr().cast(), 1) };
            if rc >= 0 {
                return;
            }
            if io::Error::last_os_error().kind() != io::ErrorKind::Interrupted {
                return;
            }
        }
    }

    pub fn clear(&self) {
        let mut buf = [0_u8; 64];
        loop {
            let rc =
                unsafe { libc::read(self.read_fd.as_raw_fd(), buf.as_mut_ptr().cast(), buf.len()) };
            if rc > 0 {
                continue;
            }
            if rc == 0 || io::Error::last_os_error().kind() != io::ErrorKind::Interrupted {
                return;
            }
        }
    }

    fn as_raw_fd(&self) -> RawFd {
        self.read_fd.as_raw_fd()
    }
}

#[cfg(unix)]
fn set_fd_nonblocking_cloexec(fd: RawFd) -> io::Result<()> {
    let flags = unsafe { libc::fcntl(fd, libc::F_GETFL) };
    if flags < 0 || unsafe { libc::fcntl(fd, libc::F_SETFL, flags | libc::O_NONBLOCK) } < 0 {
        return Err(io::Error::last_os_error());
    }
    let fd_flags = unsafe { libc::fcntl(fd, libc::F_GETFD) };
    if fd_flags < 0 || unsafe { libc::fcntl(fd, libc::F_SETFD, fd_flags | libc::FD_CLOEXEC) } < 0 {
        return Err(io::Error::last_os_error());
    }
    Ok(())
}

#[cfg(unix)]
fn wait_fd_or_wake(fd: RawFd, waker: &Waker) -> io::Result<bool> {
    let mut fds = [
        libc::pollfd {
            fd,
            events: libc::POLLIN,
            revents: 0,
        },
        libc::pollfd {
            fd: waker.as_raw_fd(),
            events: libc::POLLIN,
            revents: 0,
        },
    ];
    loop {
        let rc = unsafe { libc::poll(fds.as_mut_ptr(), fds.len() as libc::nfds_t, -1) };
        if rc >= 0 {
            return Ok(fds[1].revents != 0);
        }
        let err = io::Error::last_os_error();
        if err.kind() != io::ErrorKind::Interrupted {
            return Err(err);
        }
    }
}

#[cfg(unix)]
pub fn configure_listener(listener: &Listener) -> io::Result<()> {
    listener.set_nonblocking(interprocess::local_socket::ListenerNonblockingMode::Accept)
}

#[cfg(unix)]
pub fn configure_stream(stream: &Stream) -> io::Result<()> {
    use interprocess::local_socket::traits::Stream as _;

    stream.set_nonblocking(true)
}

#[cfg(unix)]
pub fn accept_stream(listener: &Listener, waker: &Waker) -> io::Result<Option<Stream>> {
    let Listener::UdSocket(uds) = listener;
    loop {
        match listener.accept() {
            Ok(stream) => return Ok(Some(stream)),
            Err(e) if e.kind() == io::ErrorKind::WouldBlock => {
                if wait_fd_or_wake(uds.as_fd().as_raw_fd(), waker)? {
                    return Ok(None);
                }
            }
            Err(e) => return Err(e),
        }
    }
}

#[cfg(unix)]
pub fn wait_readable_stream(receiver: &RecvHalf, waker: &Waker) -> io::Result<()> {
    let RecvHalf::UdSocket(uds) = receiver;
    let _ = wait_fd_or_wake(uds.as_stream().as_fd().as_raw_fd(), waker)?;
    Ok(())
}

#[cfg(unix)]
pub fn cancel_pending_io(_receiver: &RecvHalf) {}

#[cfg(windows)]
pub struct Waker {
    event: OwnedHandle,
}

#[cfg(windows)]
impl Waker {
    pub fn new() -> io::Result<Self> {
        Ok(Self {
            event: create_manual_reset_event()?,
        })
    }

    pub fn wake(&self) {
        unsafe {
            SetEvent(self.event.as_raw_handle());
        }
    }

    pub fn clear(&self) {
        unsafe {
            ResetEvent(self.event.as_raw_handle());
        }
    }

    fn as_raw_handle(&self) -> HANDLE {
        self.event.as_raw_handle()
    }
}

#[cfg(windows)]
fn create_manual_reset_event() -> io::Result<OwnedHandle> {
    let handle = unsafe { CreateEventW(ptr::null(), 1, 0, ptr::null()) };
    if handle.is_null() {
        return Err(io::Error::last_os_error());
    }
    // SAFETY: CreateEventW returned a newly created owned event handle.
    Ok(unsafe { OwnedHandle::from_raw_handle(handle) })
}

#[cfg(windows)]
unsafe fn wait_overlapped(
    handle: HANDLE,
    overlapped: &OVERLAPPED,
    op_event: HANDLE,
    wake_event: HANDLE,
) -> io::Result<u32> {
    let handles = [op_event, wake_event];
    let wait = WaitForMultipleObjects(handles.len() as u32, handles.as_ptr(), 0, INFINITE);
    if wait == WAIT_OBJECT_0 {
        let mut transferred = 0_u32;
        if GetOverlappedResult(handle, overlapped, &mut transferred, 1) == 0 {
            return Err(io::Error::last_os_error());
        }
        return Ok(transferred);
    }
    let wait_err = (wait == WAIT_FAILED).then(io::Error::last_os_error);
    CancelIoEx(handle, overlapped);
    let mut transferred = 0_u32;
    let ok = GetOverlappedResult(handle, overlapped, &mut transferred, 1);
    if let Some(err) = wait_err {
        return Err(err);
    }
    if ok != 0 {
        return Ok(transferred);
    }
    Err(io::Error::last_os_error())
}

#[cfg(windows)]
pub fn configure_listener(_listener: &Listener) -> io::Result<()> {
    Ok(())
}

#[cfg(windows)]
pub fn configure_stream(_stream: &Stream) -> io::Result<()> {
    Ok(())
}

#[cfg(windows)]
pub fn accept_stream(listener: &Listener, waker: &Waker) -> io::Result<Option<Stream>> {
    use interprocess::local_socket::ListenerNonblockingMode;

    let op_event = create_manual_reset_event()?;
    loop {
        let Listener::NamedPipe(pipe_listener) = listener;
        let handle = pipe_listener.inner().as_raw_handle();
        let mut overlapped = OVERLAPPED {
            hEvent: op_event.as_raw_handle(),
            ..Default::default()
        };
        unsafe {
            ResetEvent(op_event.as_raw_handle());
        }
        let connected = unsafe { ConnectNamedPipe(handle, &mut overlapped) };
        if connected == 0 {
            let err = io::Error::last_os_error();
            match err.raw_os_error().map(|code| code as u32) {
                Some(ERROR_PIPE_CONNECTED | ERROR_NO_DATA) => {}
                Some(ERROR_IO_PENDING) => {
                    match unsafe {
                        wait_overlapped(
                            handle,
                            &overlapped,
                            op_event.as_raw_handle(),
                            waker.as_raw_handle(),
                        )
                    } {
                        Ok(_) => {}
                        Err(e) if e.raw_os_error() == Some(ERROR_OPERATION_ABORTED as i32) => {
                            return Ok(None);
                        }
                        Err(e) if e.raw_os_error() == Some(ERROR_NO_DATA as i32) => {}
                        Err(e) => return Err(e),
                    }
                }
                _ => return Err(err),
            }
        }
        listener.set_nonblocking(ListenerNonblockingMode::Accept)?;
        let accepted = listener.accept();
        listener.set_nonblocking(ListenerNonblockingMode::Neither)?;
        match accepted {
            Ok(stream) => return Ok(Some(stream)),
            Err(e) if e.kind() == io::ErrorKind::WouldBlock => {}
            Err(e) => return Err(e),
        }
    }
}

#[cfg(windows)]
pub struct PipeReader<'a> {
    receiver: &'a mut RecvHalf,
    waker: &'a Waker,
    event: OwnedHandle,
}

#[cfg(windows)]
impl<'a> PipeReader<'a> {
    pub fn new(receiver: &'a mut RecvHalf, waker: &'a Waker) -> io::Result<Self> {
        Ok(Self {
            receiver,
            waker,
            event: create_manual_reset_event()?,
        })
    }
}

#[cfg(windows)]
fn normalize_pipe_read_error(err: io::Error) -> io::Result<usize> {
    match err.raw_os_error().map(|code| code as u32) {
        Some(ERROR_BROKEN_PIPE | ERROR_PIPE_NOT_CONNECTED) => Ok(0),
        _ => Err(err),
    }
}

#[cfg(windows)]
impl Read for PipeReader<'_> {
    fn read(&mut self, buffer: &mut [u8]) -> io::Result<usize> {
        if buffer.is_empty() {
            return Ok(0);
        }
        let RecvHalf::NamedPipe(pipe) = self.receiver;
        let handle = pipe.as_handle().as_raw_handle();
        let len = u32::try_from(buffer.len()).unwrap_or(u32::MAX);
        let mut overlapped = OVERLAPPED {
            hEvent: self.event.as_raw_handle(),
            ..Default::default()
        };
        unsafe {
            ResetEvent(self.event.as_raw_handle());
        }
        let ok = unsafe {
            ReadFile(
                handle,
                buffer.as_mut_ptr(),
                len,
                ptr::null_mut(),
                &mut overlapped,
            )
        };
        if ok != 0 {
            let mut read = 0_u32;
            if unsafe { GetOverlappedResult(handle, &overlapped, &mut read, 1) } == 0 {
                return normalize_pipe_read_error(io::Error::last_os_error());
            }
            return Ok(read as usize);
        }
        let err = io::Error::last_os_error();
        if err.raw_os_error() != Some(ERROR_IO_PENDING as i32) {
            return normalize_pipe_read_error(err);
        }
        match unsafe {
            wait_overlapped(
                handle,
                &overlapped,
                self.event.as_raw_handle(),
                self.waker.as_raw_handle(),
            )
        } {
            Ok(read) => Ok(read as usize),
            Err(e) if e.raw_os_error() == Some(ERROR_OPERATION_ABORTED as i32) => {
                Err(io::ErrorKind::WouldBlock.into())
            }
            Err(e) => normalize_pipe_read_error(e),
        }
    }
}

#[cfg(windows)]
pub struct PipeWriter<'a> {
    sender: &'a mut SendHalf,
    waker: &'a Waker,
    event: OwnedHandle,
}

#[cfg(windows)]
impl<'a> PipeWriter<'a> {
    pub fn new(sender: &'a mut SendHalf, waker: &'a Waker) -> io::Result<Self> {
        Ok(Self {
            sender,
            waker,
            event: create_manual_reset_event()?,
        })
    }
}

#[cfg(windows)]
impl Write for PipeWriter<'_> {
    fn write(&mut self, buffer: &[u8]) -> io::Result<usize> {
        if buffer.is_empty() {
            return Ok(0);
        }
        let SendHalf::NamedPipe(pipe) = self.sender;
        let handle = pipe.as_handle().as_raw_handle();
        let len = u32::try_from(buffer.len()).unwrap_or(u32::MAX);
        let mut overlapped = OVERLAPPED {
            hEvent: self.event.as_raw_handle(),
            ..Default::default()
        };
        unsafe {
            ResetEvent(self.event.as_raw_handle());
        }
        let ok = unsafe {
            WriteFile(
                handle,
                buffer.as_ptr(),
                len,
                ptr::null_mut(),
                &mut overlapped,
            )
        };
        if ok != 0 {
            let mut written = 0_u32;
            if unsafe { GetOverlappedResult(handle, &overlapped, &mut written, 1) } == 0 {
                return Err(io::Error::last_os_error());
            }
            return Ok(written as usize);
        }
        let err = io::Error::last_os_error();
        if err.raw_os_error() != Some(ERROR_IO_PENDING as i32) {
            return Err(err);
        }
        match unsafe {
            wait_overlapped(
                handle,
                &overlapped,
                self.event.as_raw_handle(),
                self.waker.as_raw_handle(),
            )
        } {
            Ok(written) => Ok(written as usize),
            Err(e) if e.raw_os_error() == Some(ERROR_OPERATION_ABORTED as i32) => {
                Err(io::ErrorKind::Interrupted.into())
            }
            Err(e) => Err(e),
        }
    }

    fn flush(&mut self) -> io::Result<()> {
        Ok(())
    }
}

#[cfg(windows)]
pub fn cancel_pending_io(receiver: &RecvHalf) {
    let RecvHalf::NamedPipe(pipe) = receiver;
    unsafe {
        CancelIoEx(pipe.as_handle().as_raw_handle(), ptr::null());
    }
}

#[cfg(all(test, unix))]
mod tests {
    use super::is_permitted_uid;

    #[test]
    fn admits_the_socket_owner() {
        assert!(is_permitted_uid(501, 501));
    }

    #[test]
    fn admits_root_because_the_core_runs_privileged_for_tun() {
        assert!(is_permitted_uid(0, 501));
    }

    #[test]
    fn rejects_every_other_user() {
        assert!(!is_permitted_uid(502, 501));
        assert!(!is_permitted_uid(501, 0));
    }

    fn temp_socket_path(label: &str) -> std::path::PathBuf {
        let nanos = std::time::SystemTime::now()
            .duration_since(std::time::UNIX_EPOCH)
            .unwrap()
            .as_nanos();
        std::env::temp_dir().join(format!(
            "flclash_ipc_{label}_{}_{nanos}.sock",
            std::process::id()
        ))
    }

    #[test]
    fn waker_unblocks_waiting_accept_promptly() {
        use super::{accept_stream, cleanup_socket, configure_listener, Waker};
        use interprocess::local_socket::{GenericFilePath, ListenerOptions, ToFsName};
        use std::sync::Arc;
        use std::time::{Duration, Instant};

        let path = temp_socket_path("accept_wake");
        let path_str = path.to_str().unwrap().to_owned();
        let name = path_str.clone().to_fs_name::<GenericFilePath>().unwrap();
        let listener = ListenerOptions::new().name(name).create_sync().unwrap();
        configure_listener(&listener).unwrap();

        let waker = Arc::new(Waker::new().unwrap());
        let trigger = Arc::clone(&waker);
        let handle = std::thread::spawn(move || {
            std::thread::sleep(Duration::from_millis(20));
            trigger.wake();
        });

        let started = Instant::now();
        let accepted = accept_stream(&listener, &waker).unwrap();
        let elapsed = started.elapsed();

        handle.join().unwrap();
        drop(listener);
        let _ = cleanup_socket(&path_str);

        assert!(accepted.is_none());
        assert!(elapsed >= Duration::from_millis(15));
        assert!(elapsed < Duration::from_secs(2));
    }

    #[test]
    fn waker_clear_rearms_after_signal() {
        use super::{accept_stream, cleanup_socket, configure_listener, Waker};
        use interprocess::local_socket::{GenericFilePath, ListenerOptions, ToFsName};
        use std::sync::Arc;
        use std::time::{Duration, Instant};

        let path = temp_socket_path("clear_rearm");
        let path_str = path.to_str().unwrap().to_owned();
        let name = path_str.clone().to_fs_name::<GenericFilePath>().unwrap();
        let listener = ListenerOptions::new().name(name).create_sync().unwrap();
        configure_listener(&listener).unwrap();

        let waker = Arc::new(Waker::new().unwrap());
        waker.wake();
        waker.clear();

        let trigger = Arc::clone(&waker);
        let handle = std::thread::spawn(move || {
            std::thread::sleep(Duration::from_millis(25));
            trigger.wake();
        });

        let started = Instant::now();
        let accepted = accept_stream(&listener, &waker).unwrap();
        let elapsed = started.elapsed();

        handle.join().unwrap();
        drop(listener);
        let _ = cleanup_socket(&path_str);

        assert!(accepted.is_none());
        assert!(elapsed >= Duration::from_millis(20));
        assert!(elapsed < Duration::from_secs(2));
    }

    #[test]
    fn waker_unblocks_waiting_stream_and_wakes_on_data() {
        use super::{configure_stream, wait_readable_stream, Waker};
        use interprocess::local_socket::prelude::*;
        use interprocess::local_socket::Stream;
        use std::io::{Read, Write};
        use std::os::unix::net::UnixStream;
        use std::sync::Arc;
        use std::time::{Duration, Instant};

        let (server_unix, mut client) = UnixStream::pair().unwrap();
        let server_stream = Stream::UdSocket(server_unix.into());
        configure_stream(&server_stream).unwrap();
        let (mut receiver, _sender) = server_stream.split();
        let waker = Arc::new(Waker::new().unwrap());

        let writer = std::thread::spawn(move || {
            std::thread::sleep(Duration::from_millis(20));
            client.write_all(b"ping").unwrap();
            client
        });

        wait_readable_stream(&receiver, &waker).unwrap();
        let mut buf = [0_u8; 4];
        receiver.read_exact(&mut buf).unwrap();
        assert_eq!(&buf, b"ping");
        let _client = writer.join().unwrap();

        let trigger = Arc::clone(&waker);
        let wake_thread = std::thread::spawn(move || {
            std::thread::sleep(Duration::from_millis(20));
            trigger.wake();
        });

        let started = Instant::now();
        wait_readable_stream(&receiver, &waker).unwrap();
        let elapsed = started.elapsed();

        wake_thread.join().unwrap();
        assert!(elapsed >= Duration::from_millis(15));
        assert!(elapsed < Duration::from_secs(2));
    }
}
