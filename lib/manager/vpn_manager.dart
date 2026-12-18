import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/action.dart';
import 'package:fl_clash/providers/state.dart';
import 'package:fl_clash/plugins/service.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VpnManager extends ConsumerStatefulWidget {
  final Widget child;
  final Future<VpnOptions?> Function()? readActiveOptions;
  final ValueListenable<TunnelState>? tunnelState;
  final bool? isAndroid;

  const VpnManager({
    super.key,
    this.readActiveOptions,
    this.tunnelState,
    this.isAndroid,
    required this.child,
  });

  @override
  ConsumerState<VpnManager> createState() => _VpnContainerState();
}

class _VpnContainerState extends ConsumerState<VpnManager>
    with WidgetsBindingObserver {
  VpnOptions? _lastNotifiedOptions;
  Object? _check;
  late final ValueListenable<TunnelState>? _tunnelState;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _tunnelState = widget.tunnelState ?? service?.tunnelState;
    _tunnelState?.addListener(_scheduleCheck);
    ref.listenManual(vpnOptionsProvider, (prev, next) {
      if (prev != null &&
          next != null &&
          _normalizeOptions(prev) == _normalizeOptions(next)) {
        return;
      }
      if (prev != next) {
        _scheduleCheck();
      }
    });
    ref.listenManual(isStartProvider, (_, next) {
      if (!next) _lastNotifiedOptions = null;
      _scheduleCheck();
    });
    _scheduleCheck();
  }

  void _scheduleCheck() {
    _check = null;
    debouncer.call(this, _checkOptions);
  }

  bool get _isAndroid => widget.isAndroid ?? system.isAndroid;

  // Android drops access-control UI fields and Apple-only keys on JSON round-trip.
  VpnOptions _normalizeOptions(VpnOptions options) {
    final accessControl = options.accessControlProps;
    final normalized = options.copyWith(
      accessControlProps: AccessControlProps(
        enable: accessControl.enable,
        mode: accessControl.mode,
        acceptList: accessControl.acceptList,
        rejectList: accessControl.rejectList,
      ),
    );
    if (!_isAndroid) return normalized;
    return normalized.copyWith(
      recvMsgX: true,
      sendMsgX: true,
      includeAllNetworks: false,
      excludeLocalNetworks: true,
      excludeAPNs: true,
      excludeCellularServices: true,
      enforceRoutes: false,
      excludeDeviceCommunication: true,
    );
  }

  // Mid-restart, native still reports the run being torn down.
  bool get _canCheck =>
      mounted &&
      ref.read(isStartProvider) &&
      (_tunnelState == null || _tunnelState.value == TunnelState.connected);

  Future<void> _checkOptions() async {
    if (!_canCheck) return;
    final check = Object();
    _check = check;
    try {
      final active =
          await (widget.readActiveOptions?.call() ??
              service?.getActiveVpnOptions() ??
              Future<VpnOptions?>.value());
      if (!identical(_check, check) || !_canCheck) {
        return;
      }
      final options = ref.read(vpnOptionsProvider);
      if (active == null || options == null) return;
      final comparableOptions = _normalizeOptions(options);
      final comparableActive = _normalizeOptions(active);
      if (comparableOptions == comparableActive) {
        _lastNotifiedOptions = null;
        return;
      }
      if (comparableOptions == _lastNotifiedOptions) return;
      _lastNotifiedOptions = comparableOptions;
      dialogs.showNotifier(
        currentAppLocalizations.vpnConfigChangeDetected,
        level: MessageLevel.warning,
        actionState: MessageActionState(
          actionText: currentAppLocalizations.restart,
          action: () async {
            final setupAction = ref.read(setupActionProvider.notifier);
            await setupAction.setRunning(false);
            await setupAction.setRunning(true);
          },
        ),
      );
    } catch (error) {
      commonPrint.log('Unable to read active VPN options: $error');
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _scheduleCheck();
  }

  @override
  void dispose() {
    _check = null;
    debouncer.cancel(this);
    _tunnelState?.removeListener(_scheduleCheck);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
