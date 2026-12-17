import Foundation
import NetworkExtension
import WidgetKit
import os

final class PacketTunnelProvider: NEPacketTunnelProvider {
  private struct NotifyOperation {
    let run: (@escaping () -> Void) -> Void
    let cancel: () -> Void
  }

  private static let appSessionHeaderPrefix = Data("flclash-session:".utf8)

  private let sharedStateStore = PacketTunnelSharedStateStore()
  private let networkConfiguration = PacketTunnelNetworkConfiguration()
  private let notifyQueue = DispatchQueue(
    label: "\(PacketTunnelEnvironment.extensionBundleIdentifier).notify"
  )
  private var activeAppSessionID: String?
  private var notifyGeneration: UInt64 = 0
  private var desiredNotifyKinds: Set<NotifyKind> = []
  private var pausedByOverflow = false
  private var notifyOperationInFlight = false
  private var pendingNotifyOperations: [NotifyOperation] = []
  private lazy var eventQueue = NECoreEventQueue(
    sharedStateStore: sharedStateStore
  ) { [weak self] in
    self?.handleCoreInactive()
  }
  private let logger = Logger(
    subsystem: PacketTunnelEnvironment.extensionBundleIdentifier,
    category: "PacketTunnelProvider"
  )

  override func startTunnel(
    options: [String: NSObject]?,
    completionHandler: @escaping (Error?) -> Void
  ) {
    logger.info("startTunnel begin")
    resetNotifyState()
    sharedStateStore.clearRunTime()
    reloadWidgets()
    guard let snapshot = sharedStateStore.loadVPNOptionsSnapshot() else {
      logger.error("startTunnel failed: missing vpn options")
      completionHandler(PacketTunnelProviderError.missingVPNOptions)
      return
    }
    let vpnOptions = snapshot.options
    logger.info(
      "startTunnel options stack=\(vpnOptions.stack, privacy: .public) ipv6=\(vpnOptions.ipv6, privacy: .public) captureDns=\(vpnOptions.captureDns, privacy: .public) systemProxy=\(vpnOptions.systemProxy, privacy: .public)"
    )

    setTunnelNetworkSettings(
      networkConfiguration.makeSettings(for: vpnOptions)
    ) { error in
      if let error {
        self.logger.error(
          "setTunnelNetworkSettings failed: \(error.localizedDescription, privacy: .public)"
        )
        completionHandler(error)
        return
      }
      self.logger.info("setTunnelNetworkSettings completed")
      guard
        let tunnelFileDescriptor =
          self.networkConfiguration.tunnelFileDescriptor()
      else {
        self.logger.error(
          "startTunnel failed: tunnel file descriptor missing"
        )
        completionHandler(
          PacketTunnelProviderError.couldNotDetermineFileDescriptor
        )
        return
      }
      self.logger.debug(
        "startTunnel fileDescriptor=\(tunnelFileDescriptor, privacy: .public)"
      )
      self.eventQueue.start()
      let initParams = self.sharedStateStore.makeInitParams()
      let setupParams = self.sharedStateStore.loadSetupParams()
      self.logger.info(
        "quickSetup initParams=\(initParams, privacy: .public)"
      )
      NECoreBridge.quickSetup(
        withInitParams: initParams,
        setupParams: setupParams
      ) { result in
        if let result,
          !result.isEmpty
        {
          let message = String(data: result, encoding: .utf8) ?? "unknown core error"
          self.logger.error(
            "quickSetup failed: \(message, privacy: .public)"
          )
          completionHandler(PacketTunnelProviderError.couldNotStartCoreTun)
          return
        }
        self.logger.info("quickSetup completed")
        let coreTunOptions = CoreTunOptions(
          stack: vpnOptions.stack,
          address: self.networkConfiguration.tunAddress(for: vpnOptions),
          dns: self.networkConfiguration.tunDNS(for: vpnOptions),
          mtu: vpnOptions.mtu,
          disableIcmpForwarding: vpnOptions.disableIcmpForwarding,
          endpointIndependentNat: vpnOptions.endpointIndependentNat,
          congestionController: vpnOptions.congestionController,
          forwardMulticast: vpnOptions.forwardMulticast,
          recvMsgX: vpnOptions.recvMsgX,
          sendMsgX: vpnOptions.sendMsgX
        )
        guard let coreTunOptionsData = try? JSONEncoder().encode(coreTunOptions)
        else {
          completionHandler(PacketTunnelProviderError.couldNotStartCoreTun)
          return
        }
        let started = NECoreBridge.startTun(
          withFileDescriptor: tunnelFileDescriptor,
          options: coreTunOptionsData
        )
        self.logger.info(
          "NECoreBridge.startTun result=\(started, privacy: .public)"
        )
        if started {
          self.sharedStateStore.saveRunTime(vpnOptions: snapshot.data)
        }
        completionHandler(
          started ? nil : PacketTunnelProviderError.couldNotStartCoreTun
        )
      }
    }
  }

  override func stopTunnel(
    with reason: NEProviderStopReason,
    completionHandler: @escaping () -> Void
  ) {
    logger.info("stopTunnel reason=\(reason.rawValue, privacy: .public)")
    resetNotifyState()
    sharedStateStore.clearRunTime()
    reloadWidgets()
    eventQueue.stop()
    NECoreBridge.stopTun()
    guard reason == .userInitiated else {
      completionHandler()
      return
    }
    NETunnelProviderManager.loadAllFromPreferences { managers, error in
      if let error {
        self.logger.error(
          "stopTunnel loadAllFromPreferences error=\(error.localizedDescription, privacy: .public)"
        )
        completionHandler()
        return
      }
      guard
        let manager = managers?.first(where: { manager in
          guard
            let proto = manager.protocolConfiguration
              as? NETunnelProviderProtocol
          else {
            return false
          }
          return proto.providerBundleIdentifier == PacketTunnelEnvironment.extensionBundleIdentifier
        })
      else {
        completionHandler()
        return
      }
      manager.isOnDemandEnabled = false
      manager.saveToPreferences { error in
        if let error {
          self.logger.error(
            "stopTunnel saveToPreferences error=\(error.localizedDescription, privacy: .public)"
          )
        }
        completionHandler()
      }
    }
  }

  override func handleAppMessage(
    _ messageData: Data,
    completionHandler: ((Data?) -> Void)?
  ) {
    let (sessionID, payload) = unwrapAppSession(from: messageData)
    logger.debug(
      "handleAppMessage bytes=\(payload.count, privacy: .public)"
    )
    eventQueue.markCoreResponsive()
    guard let completionHandler else {
      scheduleSessionSyncOrResumeNotify(sessionID: sessionID)
      logger.warning("handleAppMessage ignored: missing completion handler")
      return
    }
    if let action = notifyAction(for: payload) {
      handleNotifyMessage(
        payload,
        sessionID: sessionID,
        action: action,
        completionHandler: completionHandler
      )
      return
    }
    scheduleSessionSyncOrResumeNotify(sessionID: sessionID)
    invokeCoreMessage(payload, completionHandler: completionHandler)
  }

  private func invokeCoreMessage(
    _ messageData: Data,
    completionHandler: @escaping (Data?) -> Void,
    onComplete: (() -> Void)? = nil
  ) {
    NECoreBridge.invokeMethod(messageData) { response in
      guard let response else {
        self.logger.warning("handleAppMessage empty core response")
        completionHandler(
          self.methodErrorResponse(
            messageData: messageData,
            code: "empty_response",
            message: "empty core response"
          )
        )
        onComplete?()
        return
      }
      self.logger.debug(
        "handleAppMessage response bytes=\(response.count, privacy: .public)"
      )
      completionHandler(response)
      onComplete?()
    }
  }

  private func methodErrorResponse(
    messageData: Data,
    code: String,
    message: String
  ) -> Data? {
    var payload: [String: Any] = [
      "result": NSNull(),
      "error": [
        "code": code,
        "message": message,
        "details": NSNull(),
      ],
    ]
    if let id = methodCallID(messageData) {
      payload["id"] = id
    }
    return try? JSONSerialization.data(withJSONObject: payload)
  }

  private func unwrapAppSession(from messageData: Data) -> (
    sessionID: String?,
    payload: Data
  ) {
    let prefix = Self.appSessionHeaderPrefix
    guard messageData.starts(with: prefix),
      let newlineIndex = messageData[prefix.count...].firstIndex(
        of: UInt8(ascii: "\n")
      )
    else {
      return (nil, messageData)
    }
    guard
      let sessionID = String(
        data: Data(messageData[prefix.count..<newlineIndex]),
        encoding: .utf8
      ),
      !sessionID.isEmpty
    else {
      return (nil, messageData)
    }
    let payloadStart = messageData.index(after: newlineIndex)
    return (sessionID, Data(messageData[payloadStart...]))
  }

  private func methodCallID(_ messageData: Data) -> String? {
    guard
      let object = try? JSONSerialization.jsonObject(with: messageData)
        as? [String: Any]
    else {
      return nil
    }
    return object["id"] as? String
  }

  private func notifyAction(for messageData: Data) -> NotifyAction? {
    guard
      let object = try? JSONSerialization.jsonObject(with: messageData)
        as? [String: Any]
    else {
      return nil
    }
    switch object["method"] as? String {
    case "startLogNotify":
      return .start(.log)
    case "stopLogNotify":
      return .stop(.log)
    case "startRequestNotify":
      return .start(.request)
    case "stopRequestNotify":
      return .stop(.request)
    case "startDnsNotify":
      return .start(.dns)
    case "stopDnsNotify":
      return .stop(.dns)
    default:
      return nil
    }
  }

  private func resetNotifyState() {
    notifyQueue.async { [weak self] in
      guard let self else {
        return
      }
      self.notifyGeneration &+= 1
      self.activeAppSessionID = nil
      self.desiredNotifyKinds.removeAll()
      self.pausedByOverflow = false
      let cancelled = self.pendingNotifyOperations
      self.pendingNotifyOperations.removeAll()
      for operation in cancelled {
        operation.cancel()
      }
    }
  }

  private func enqueueNotifyOperation(
    cancel: @escaping () -> Void = {},
    run: @escaping (@escaping () -> Void) -> Void
  ) {
    notifyQueue.async { [weak self] in
      guard let self else {
        cancel()
        return
      }
      self.pendingNotifyOperations.append(
        NotifyOperation(run: run, cancel: cancel)
      )
      self.drainNotifyOperations()
    }
  }

  private func drainNotifyOperations() {
    guard !notifyOperationInFlight, !pendingNotifyOperations.isEmpty else {
      return
    }
    let operation = pendingNotifyOperations.removeFirst()
    notifyOperationInFlight = true
    operation.run { [weak self] in
      guard let self else {
        return
      }
      self.notifyQueue.async {
        self.notifyOperationInFlight = false
        self.drainNotifyOperations()
      }
    }
  }

  private func handleCoreInactive() {
    enqueueNotifyOperation { [weak self] done in
      guard let self, !self.eventQueue.isCoreActive else {
        done()
        return
      }
      self.notifyGeneration &+= 1
      let generation = self.notifyGeneration
      self.pausedByOverflow = true
      let methods = NotifyKind.allCases.map(\.stopMethod)
      self.invokeNotifyMethodsSequentially(
        methods,
        generation: generation,
        shouldContinue: { [weak self] in
          guard let self else {
            return false
          }
          return !self.eventQueue.isCoreActive
        }
      ) { _ in
        done()
      }
    }
  }

  private func scheduleSessionSyncOrResumeNotify(sessionID: String?) {
    enqueueNotifyOperation { [weak self] done in
      guard let self else {
        done()
        return
      }
      if let sessionID, sessionID != self.activeAppSessionID {
        let previousSession = self.activeAppSessionID
        let orphanedKinds = self.desiredNotifyKinds
        self.activeAppSessionID = sessionID
        self.desiredNotifyKinds.removeAll()
        self.pausedByOverflow = false
        self.notifyGeneration &+= 1
        let generation = self.notifyGeneration
        guard previousSession != nil, !orphanedKinds.isEmpty else {
          done()
          return
        }
        let methods = NotifyKind.allCases
          .filter { orphanedKinds.contains($0) }
          .map(\.stopMethod)
        self.invokeNotifyMethodsSequentially(
          methods,
          generation: generation,
          shouldContinue: { [weak self] in
            self?.activeAppSessionID == sessionID
          }
        ) { _ in
          done()
        }
        return
      }
      guard self.pausedByOverflow, self.eventQueue.isCoreActive else {
        done()
        return
      }
      self.notifyGeneration &+= 1
      let generation = self.notifyGeneration
      self.pausedByOverflow = false
      let methods = NotifyKind.allCases
        .filter { self.desiredNotifyKinds.contains($0) }
        .map(\.startMethod)
      self.invokeNotifyMethodsSequentially(
        methods,
        generation: generation,
        shouldContinue: { [weak self] in
          self?.eventQueue.isCoreActive ?? false
        }
      ) { [weak self] completedAll in
        if let self, !completedAll, self.notifyGeneration == generation {
          self.pausedByOverflow = true
        }
        done()
      }
    }
  }

  private func handleNotifyMessage(
    _ messageData: Data,
    sessionID: String?,
    action: NotifyAction,
    completionHandler: @escaping (Data?) -> Void
  ) {
    enqueueNotifyOperation(
      cancel: { [weak self] in
        completionHandler(
          self?.methodErrorResponse(
            messageData: messageData,
            code: "tunnel_stopped",
            message: "tunnel stopped"
          )
        )
      }
    ) { [weak self] done in
      guard let self else {
        completionHandler(nil)
        done()
        return
      }
      self.notifyGeneration &+= 1
      let generation = self.notifyGeneration
      let sessionChanged: Bool
      let followUpMethods: [String]
      let restorePausedOnAbort: Bool
      if let sessionID, sessionID != self.activeAppSessionID {
        sessionChanged = true
        let previousSession = self.activeAppSessionID
        let orphanedKinds = self.desiredNotifyKinds
        self.activeAppSessionID = sessionID
        self.desiredNotifyKinds.removeAll()
        self.pausedByOverflow = false
        followUpMethods = previousSession != nil
          ? NotifyKind.allCases
            .filter { orphanedKinds.contains($0) && $0 != action.kind }
            .map(\.stopMethod)
          : []
        restorePausedOnAbort = false
      } else {
        sessionChanged = false
        if self.pausedByOverflow && self.eventQueue.isCoreActive {
          self.pausedByOverflow = false
          followUpMethods = NotifyKind.allCases
            .filter { self.desiredNotifyKinds.contains($0) && $0 != action.kind }
            .map(\.startMethod)
        } else {
          followUpMethods = []
        }
        restorePausedOnAbort = true
      }
      switch action {
      case .start(let kind):
        self.desiredNotifyKinds.insert(kind)
      case .stop(let kind):
        self.desiredNotifyKinds.remove(kind)
      }
      self.invokeCoreMessage(messageData, completionHandler: completionHandler) {
        [weak self] in
        guard let self else {
          done()
          return
        }
        self.notifyQueue.async { [weak self] in
          guard let self else {
            done()
            return
          }
          self.invokeNotifyMethodsSequentially(
            followUpMethods,
            generation: generation,
            shouldContinue: { [weak self] in
              guard let self else {
                return false
              }
              return sessionChanged
                ? self.activeAppSessionID == sessionID
                : self.eventQueue.isCoreActive
            }
          ) { [weak self] completedAll in
            if let self,
              restorePausedOnAbort,
              !completedAll,
              self.notifyGeneration == generation
            {
              self.pausedByOverflow = true
            }
            done()
          }
        }
      }
    }
  }

  private func invokeNotifyMethodsSequentially(
    _ methods: [String],
    generation: UInt64,
    shouldContinue: @escaping () -> Bool,
    completion: @escaping (Bool) -> Void
  ) {
    guard let method = methods.first else {
      completion(true)
      return
    }
    guard notifyGeneration == generation, shouldContinue() else {
      completion(false)
      return
    }
    let remaining = Array(methods.dropFirst())
    let payload: [String: Any] = [
      "method": method,
      "arguments": NSNull(),
    ]
    guard let data = try? JSONSerialization.data(withJSONObject: payload) else {
      invokeNotifyMethodsSequentially(
        remaining,
        generation: generation,
        shouldContinue: shouldContinue,
        completion: completion
      )
      return
    }
    NECoreBridge.invokeMethod(data) { [weak self] _ in
      guard let self else {
        completion(false)
        return
      }
      self.notifyQueue.async {
        self.invokeNotifyMethodsSequentially(
          remaining,
          generation: generation,
          shouldContinue: shouldContinue,
          completion: completion
        )
      }
    }
  }

  private func reloadWidgets() {
    WidgetCenter.shared.reloadTimelines(
      ofKind: "\(PacketTunnelEnvironment.widgetIdentifier).Status"
    )
    if #available(iOS 18.0, *) {
      ControlCenter.shared.reloadControls(
        ofKind: PacketTunnelEnvironment.widgetIdentifier
      )
    }
  }
}

private enum NotifyKind: CaseIterable, Hashable {
  case log
  case request
  case dns

  var startMethod: String {
    switch self {
    case .log:
      return "startLogNotify"
    case .request:
      return "startRequestNotify"
    case .dns:
      return "startDnsNotify"
    }
  }

  var stopMethod: String {
    switch self {
    case .log:
      return "stopLogNotify"
    case .request:
      return "stopRequestNotify"
    case .dns:
      return "stopDnsNotify"
    }
  }
}

private enum NotifyAction {
  case start(NotifyKind)
  case stop(NotifyKind)

  var kind: NotifyKind {
    switch self {
    case .start(let kind), .stop(let kind):
      return kind
    }
  }
}

private struct CoreTunOptions: Encodable {
  let stack: String
  let address: String
  let dns: String
  let mtu: Int
  let disableIcmpForwarding: Bool
  let endpointIndependentNat: Bool
  let congestionController: String
  let forwardMulticast: Bool
  let recvMsgX: Bool
  let sendMsgX: Bool
}

private enum PacketTunnelProviderError: LocalizedError {
  case missingVPNOptions
  case couldNotDetermineFileDescriptor
  case couldNotStartCoreTun

  var errorDescription: String? {
    switch self {
    case .missingVPNOptions:
      return "missing VPN options"
    case .couldNotDetermineFileDescriptor:
      return "could not determine tunnel file descriptor"
    case .couldNotStartCoreTun:
      return "could not start core TUN"
    }
  }
}
