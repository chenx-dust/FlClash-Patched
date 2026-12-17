import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'dart:ui' show Locale;

import 'package:dio/dio.dart';
import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/plugins/service.dart';
import 'package:fl_clash/providers/config.dart';
import 'package:fl_clash/providers/core.dart';
import 'package:fl_clash/providers/state.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'generated/app.g.dart';

@Riverpod(keepAlive: true)
class AuthorizedTunEnable extends _$AuthorizedTunEnable
    with AutoDisposeNotifierMixin {
  @override
  TunAuthorizationState build() {
    return TunAuthorizationState.none;
  }
}

@Riverpod(keepAlive: true)
class Logs extends _$Logs with AutoDisposeNotifierMixin {
  @override
  FixedList<Log> build() {
    return FixedList(maxLogsLength);
  }

  void add(Log value) {
    addLogs([value]);
  }

  void addLogs(List<Log> values) {
    if (!ref.mounted) {
      return;
    }
    final logLevel = ref.read(patchClashConfigProvider).logLevel;
    var nextState = state;
    for (final value in values) {
      if (logLevel.allows(value.logLevel)) {
        nextState = nextState.append(value);
      }
    }
    if (nextState == state) {
      return;
    }
    value = nextState;
  }

  Future<bool> exportLogs() async {
    final logString = await encodeLogsTask(value.list);
    final tempFilePath = await appPath.tempFilePath;
    final file = File(tempFilePath);
    await file.safeWriteAsString(logString);
    bool res = false;
    res = await picker.saveFileWithPath(logFileName, tempFilePath) != null;
    return res;
  }
}

@Riverpod(keepAlive: true)
class Requests extends _$Requests with AutoDisposeNotifierMixin {
  @override
  FixedList<TrackerInfo> build() {
    return FixedList(maxRequestsLength);
  }

  void addRequest(TrackerInfo value) {
    addRequests([value]);
  }

  void addRequests(List<TrackerInfo> values) {
    if (!ref.mounted) {
      return;
    }
    var nextState = state;
    for (final value in values) {
      nextState = nextState.append(value);
    }
    if (nextState == state) {
      return;
    }
    value = nextState;
  }
}

@Riverpod(keepAlive: true)
class DnsQueries extends _$DnsQueries with AutoDisposeNotifierMixin {
  @override
  FixedList<DnsQuery> build() {
    return FixedList(maxDnsQueriesLength);
  }

  void addQuery(DnsQuery value) {
    addQueries([value]);
  }

  void addQueries(List<DnsQuery> values) {
    if (!ref.mounted || values.isEmpty) {
      return;
    }
    var nextState = state;
    for (final value in values) {
      nextState = nextState.append(value);
    }
    if (nextState == state) {
      return;
    }
    value = nextState;
  }
}

@Riverpod(keepAlive: true)
class Providers extends _$Providers with AutoDisposeNotifierMixin {
  @override
  List<ExternalProvider> build() {
    return [];
  }

  void setProvider(ExternalProvider? provider) {
    if (provider == null) return;
    final index = value.indexWhere((item) => item.name == provider.name);
    if (index == -1) return;
    final newState = List<ExternalProvider>.from(value)..[index] = provider;
    value = newState;
  }

  Future<void> syncProviders() async {
    value = await ref.read(coreHandlerProvider).getExternalProviders();
  }
}

@Riverpod(keepAlive: true)
class Packages extends _$Packages with AutoDisposeNotifierMixin {
  @override
  List<Package> build() {
    return [];
  }
}

@Riverpod(keepAlive: true)
class SystemBrightness extends _$SystemBrightness
    with AutoDisposeNotifierMixin {
  @override
  Brightness build() {
    return Brightness.dark;
  }
}

@Riverpod(keepAlive: true)
class Traffics extends _$Traffics with AutoDisposeNotifierMixin {
  @override
  FixedList<Traffic> build() {
    return FixedList(trafficSampleLength);
  }

  void addTraffic(Traffic value) {
    if (!ref.mounted) {
      return;
    }
    if (value.up == 0 &&
        value.down == 0 &&
        state.list.every((item) => item.up == 0 && item.down == 0)) {
      return;
    }
    this.value = state.append(value);
  }

  void clear() {
    value = state.copyWith()..clear();
  }
}

@Riverpod(keepAlive: true)
class TotalTraffic extends _$TotalTraffic with AutoDisposeNotifierMixin {
  @override
  Traffic build() {
    return const Traffic();
  }
}

@Riverpod(keepAlive: true)
class LoadedLocale extends _$LoadedLocale with AutoDisposeNotifierMixin {
  @override
  Locale? build() {
    return null;
  }
}

@Riverpod(keepAlive: true)
class LocalIp extends _$LocalIp with AutoDisposeNotifierMixin {
  @override
  String? build() {
    return null;
  }
}

@Riverpod(keepAlive: true)
class RunTime extends _$RunTime with AutoDisposeNotifierMixin {
  @override
  int? build() {
    return null;
  }
}

@Riverpod(keepAlive: true)
class ViewSize extends _$ViewSize with AutoDisposeNotifierMixin {
  @override
  Size build() {
    return Size.zero;
  }
}

@Riverpod(keepAlive: true)
class SideWidth extends _$SideWidth with AutoDisposeNotifierMixin {
  @override
  double build() {
    return 0;
  }
}

@Riverpod(keepAlive: true)
double viewWidth(Ref ref) {
  return ref.watch(viewSizeProvider).width;
}

@Riverpod(keepAlive: true)
ViewMode viewMode(Ref ref) {
  return getViewMode(ref.watch(viewWidthProvider));
}

@Riverpod(keepAlive: true)
bool isMobileView(Ref ref) {
  return ref.watch(viewModeProvider) == ViewMode.mobile;
}

@Riverpod(keepAlive: true)
double viewHeight(Ref ref) {
  return ref.watch(viewSizeProvider).height;
}

@Riverpod(keepAlive: true)
class Init extends _$Init with AutoDisposeNotifierMixin {
  @override
  bool build() {
    return false;
  }
}

@Riverpod(keepAlive: true)
class CurrentPageLabel extends _$CurrentPageLabel
    with AutoDisposeNotifierMixin {
  @override
  PageLabel build() {
    return PageLabel.dashboard;
  }

  void toPage(PageLabel pageLabel) {
    value = pageLabel;
  }

  void toProfiles() {
    toPage(PageLabel.profiles);
  }
}

@Riverpod(keepAlive: true)
class ProxyFocus extends _$ProxyFocus with AutoDisposeNotifierMixin {
  @override
  ({String groupName, String? proxyName})? build() {
    ref.listen(currentPageLabelProvider, (_, next) {
      if (next != PageLabel.proxies) state = null;
    });
    ref.listen(currentProfileIdProvider, (_, _) => state = null);
    return null;
  }
}

@Riverpod(keepAlive: true)
class SortNum extends _$SortNum with AutoDisposeNotifierMixin {
  @override
  int build() {
    return 0;
  }

  int add() => state++;
}

@Riverpod(keepAlive: true)
class CheckIpNum extends _$CheckIpNum with AutoDisposeNotifierMixin {
  @override
  int build() {
    return 0;
  }

  int add() => state++;
}

@Riverpod(keepAlive: true)
class Version extends _$Version with AutoDisposeNotifierMixin {
  @override
  int build() {
    return 0;
  }
}

@Riverpod(keepAlive: true)
class Groups extends _$Groups with AutoDisposeNotifierMixin {
  @override
  List<Group> build() {
    return [];
  }
}

// Groups lag a profile switch until the Core reloads, so selections must be
// read from the profile the groups came from, not the current one.
@Riverpod(keepAlive: true)
class GroupsProfileId extends _$GroupsProfileId with AutoDisposeNotifierMixin {
  @override
  int? build() {
    return null;
  }
}

@Riverpod(keepAlive: true)
class DelayDataSource extends _$DelayDataSource with AutoDisposeNotifierMixin {
  DelayMap? _owned;
  DelayMap? _published;

  @override
  DelayMap build() {
    return {};
  }

  void setDelay(Delay delay) {
    setDelays([delay]);
  }

  /// Publishes a live view, so a dependent that keeps the map must copy it.
  void setDelays(Iterable<Delay> delays) {
    final delayMap = _ownedDelayMap();
    var changed = false;
    for (final delay in delays) {
      if (delayMap[delay.url]?[delay.name] == delay.value) {
        continue;
      }
      (delayMap[delay.url] ??= {})[delay.name] = delay.value;
      changed = true;
    }
    if (changed) {
      value = _published = UnmodifiableMapView(delayMap);
    }
  }

  DelayMap _ownedDelayMap() {
    final owned = _owned;
    if (owned != null && identical(state, _published)) {
      return owned;
    }
    return _owned = {
      for (final entry in state.entries) entry.key: {...entry.value},
    };
  }
}

@Riverpod(keepAlive: true)
class PendingDelayTests extends _$PendingDelayTests
    with AutoDisposeNotifierMixin {
  final Map<String, int> _counts = {};
  final Set<String> _keys = {};

  @override
  Set<String> build() {
    return const <String>{};
  }

  void acquire(Iterable<String> keys) {
    var added = false;
    for (final key in keys) {
      final count = _counts[key] ?? 0;
      _counts[key] = count + 1;
      added |= _keys.add(key);
    }
    if (added) {
      _publish();
    }
  }

  void release(Iterable<String> keys) {
    var removed = false;
    for (final key in keys) {
      final count = _counts[key];
      if (count == null) {
        continue;
      }
      if (count > 1) {
        _counts[key] = count - 1;
        continue;
      }
      _counts.remove(key);
      _keys.remove(key);
      removed = true;
    }
    if (removed) {
      _publish();
    }
  }

  void clear() {
    if (_counts.isEmpty) {
      return;
    }
    _counts.clear();
    _keys.clear();
    _publish();
  }

  void _publish() {
    value = UnmodifiableSetView(_keys);
  }
}

@Riverpod(keepAlive: true)
class SystemUiOverlayStyleState extends _$SystemUiOverlayStyleState
    with AutoDisposeNotifierMixin {
  @override
  SystemUiOverlayStyle build() {
    return const SystemUiOverlayStyle();
  }
}

@Riverpod(name: 'coreStatusProvider', keepAlive: true)
class _CoreStatus extends _$CoreStatus with AutoDisposeNotifierMixin {
  @override
  CoreStatus build() {
    return CoreStatus.disconnected;
  }
}

@riverpod
class Query extends _$Query with AutoDisposeNotifierMixin {
  @override
  String build(QueryTag tag) {
    return '';
  }
}

@riverpod
class SearchUseRegex extends _$SearchUseRegex with AutoDisposeNotifierMixin {
  @override
  bool build(QueryTag tag) {
    return false;
  }
}

@Riverpod(keepAlive: true)
class Loading extends _$Loading with AutoDisposeNotifierMixin {
  DateTime? _start;
  Timer? _timer;

  @override
  bool build(LoadingTag tag) {
    ref.onDispose(() {
      _timer?.cancel();
    });
    return false;
  }

  void start() {
    _timer?.cancel();
    _timer = null;
    _start = DateTime.now();
    value = true;
  }

  Future<void> stop() async {
    if (_start == null) {
      value = false;
      return;
    }
    final startedAt = _start!;
    final elapsed = DateTime.now().difference(_start!).inMilliseconds;
    const minDuration = 1000;
    if (elapsed >= minDuration) {
      value = false;
      return;
    }
    _timer = Timer(Duration(milliseconds: minDuration - elapsed), () {
      if (_start != startedAt) {
        return;
      }
      value = false;
    });
  }
}

@riverpod
class Items extends _$Items with AutoDisposeNotifierMixin {
  @override
  Set<dynamic> build(String key) {
    return {};
  }
}

@riverpod
class Item extends _$Item with AutoDisposeNotifierMixin {
  @override
  dynamic build(String key) {
    return null;
  }
}

@Riverpod(keepAlive: true)
class UpdatingKeys extends _$UpdatingKeys {
  final _operations = <String, Set<int>>{};
  final _scopes = <String, UpdatingScope>{};
  int _operation = 0;

  @override
  Set<String> build() {
    ref.listen(coreStatusProvider, (_, next) {
      if (next != CoreStatus.connected) {
        _discardScope(UpdatingScope.core);
      }
    });
    return const <String>{};
  }

  int start(String key, {UpdatingScope scope = UpdatingScope.local}) {
    final operation = ++_operation;
    _operations.putIfAbsent(key, () => <int>{}).add(operation);
    _scopes[key] = scope;
    if (!state.contains(key)) {
      state = {...state, key};
    }
    return operation;
  }

  void stop(String key, int operation) {
    final operations = _operations[key];
    if (operations == null) {
      return;
    }
    operations.remove(operation);
    if (operations.isNotEmpty) {
      return;
    }
    _discard([key]);
  }

  void stopKeys(Iterable<String> keys) {
    _discard(keys.toList());
  }

  UpdatingScope? scopeOf(String key) => _scopes[key];

  void _discardScope(UpdatingScope scope) {
    _discard(state.where((key) => _scopes[key] == scope).toList());
  }

  void _discard(List<String> keys) {
    if (keys.isEmpty) {
      return;
    }
    for (final key in keys) {
      _operations.remove(key);
      _scopes.remove(key);
    }
    final next = state.where((key) => !keys.contains(key)).toSet();
    if (next.length == state.length) {
      return;
    }
    state = next;
  }
}

@riverpod
bool isUpdating(Ref ref, String name) {
  return ref.watch(updatingKeysProvider).contains(name);
}

@Riverpod(keepAlive: true)
TunnelState? tunnelState(Ref ref) {
  if (!system.isIOS) {
    return null;
  }
  final source = Service().tunnelState;
  source.addListener(ref.invalidateSelf);
  ref.onDispose(() => source.removeListener(ref.invalidateSelf));
  return source.value;
}

@Riverpod(keepAlive: true)
class NetworkDetection extends _$NetworkDetection
    with AutoDisposeNotifierMixin {
  static const _timeoutDisplayDelay = Duration(seconds: 2);

  bool? _preIsStart;
  CancelToken? _cancelToken;
  Timer? _timeoutTimer;
  int _checkVersion = 0;

  @override
  NetworkDetectionState build() {
    ref.listen(tunnelStateProvider, (_, _) => _onTunnelStateChanged());
    ref.listen(isStartProvider, (_, _) {
      if (ref.read(tunnelStateProvider) != null) {
        _onTunnelStateChanged();
      }
    });
    ref.onDispose(() {
      debouncer.cancel(FunctionTag.checkIp);
      _resetCheckSession(null);
    });
    return const NetworkDetectionState(isLoading: true, ipInfo: null);
  }

  bool get _canCheck {
    final tunnelState = ref.read(tunnelStateProvider);
    if (tunnelState == null) {
      return true;
    }
    return ref.read(isStartProvider)
        ? tunnelState == TunnelState.connected
        : tunnelState == TunnelState.disconnected;
  }

  void _onTunnelStateChanged() {
    debouncer.cancel(FunctionTag.checkIp);
    _resetCheckSession(null);
    _preIsStart = null;
    state = state.copyWith(isLoading: true, ipInfo: null);
    if (_canCheck && ref.read(checkIpProvider).containsDetection) {
      startCheck();
    }
  }

  void startCheck() {
    debouncer.call(FunctionTag.checkIp, () {
      _checkIp();
    }, duration: commonDuration);
  }

  void toggleIpVisibility() {
    state = state.copyWith(isIpVisible: !state.isIpVisible);
  }

  Future<void> _checkIp() async {
    final isInit = ref.read(initProvider);
    if (!isInit || !_canCheck) {
      return;
    }
    final isStart = ref.read(isStartProvider);
    if (!isStart && _preIsStart == false && state.ipInfo != null) {
      return;
    }
    final cancelToken = CancelToken();
    final version = _resetCheckSession(cancelToken);
    commonPrint.log('checkIp start');
    state = state.copyWith(isLoading: true, ipInfo: null);
    _preIsStart = isStart;
    final res = await request.checkIp(cancelToken: cancelToken);
    commonPrint.log('checkIp res: $res');

    if (!ref.mounted ||
        !_canCheck ||
        version != _checkVersion ||
        cancelToken != _cancelToken) {
      return;
    }
    final ipInfo = res.data;
    if (ipInfo == null) {
      _delayTimeoutDisplay(version);
      return;
    }
    state = state.copyWith(isLoading: false, ipInfo: ipInfo);
  }

  int _resetCheckSession(CancelToken? cancelToken) {
    _cancelTimeoutTimer();
    final version = ++_checkVersion;
    final previousCancelToken = _cancelToken;
    _cancelToken = cancelToken;
    previousCancelToken?.cancel();
    return version;
  }

  void _delayTimeoutDisplay(int version) {
    _cancelTimeoutTimer();
    _timeoutTimer = Timer(_timeoutDisplayDelay, () {
      _timeoutTimer = null;
      if (!ref.mounted ||
          !_canCheck ||
          version != _checkVersion ||
          state.ipInfo != null) {
        return;
      }
      state = state.copyWith(isLoading: false, ipInfo: null);
    });
  }

  void _cancelTimeoutTimer() {
    _timeoutTimer?.cancel();
    _timeoutTimer = null;
  }
}

@Riverpod(keepAlive: true)
class CurrentSSID extends _$CurrentSSID with AutoDisposeNotifierMixin {
  @override
  String? build() {
    return null;
  }
}

@Riverpod(keepAlive: true)
class HotKeyFailures extends _$HotKeyFailures with AutoDisposeNotifierMixin {
  @override
  Map<HotAction, String> build() {
    return const {};
  }
}

@Riverpod(keepAlive: true)
class HotKeyRecording extends _$HotKeyRecording with AutoDisposeNotifierMixin {
  @override
  bool build() {
    return false;
  }

  void stop() {
    if (!ref.mounted) {
      return;
    }
    value = false;
  }
}

List<Override> buildAppStateOverrides(AppState appState) {
  return [
    initProvider.overrideWithBuild((_, _) => appState.isInit),
    currentPageLabelProvider.overrideWithBuild((_, _) => appState.pageLabel),
    packagesProvider.overrideWithBuild((_, _) => appState.packages),
    sortNumProvider.overrideWithBuild((_, _) => appState.sortNum),
    viewSizeProvider.overrideWithBuild((_, _) => appState.viewSize),
    sideWidthProvider.overrideWithBuild((_, _) => appState.sideWidth),
    delayDataSourceProvider.overrideWithBuild((_, _) => appState.delayMap),
    groupsProvider.overrideWithBuild((_, _) => appState.groups),
    checkIpNumProvider.overrideWithBuild((_, _) => appState.checkIpNum),
    systemBrightnessProvider.overrideWithBuild((_, _) => appState.brightness),
    runTimeProvider.overrideWithBuild((_, _) => appState.runTime),
    providersProvider.overrideWithBuild((_, _) => appState.providers),
    localIpProvider.overrideWithBuild((_, _) => appState.localIp),
    requestsProvider.overrideWithBuild((_, _) => appState.requests),
    versionProvider.overrideWithBuild((_, _) => appState.version),
    logsProvider.overrideWithBuild((_, _) => appState.logs),
    trafficsProvider.overrideWithBuild((_, _) => appState.traffics),
    totalTrafficProvider.overrideWithBuild((_, _) => appState.totalTraffic),
    authorizedTunEnableProvider.overrideWithBuild(
      (_, _) => appState.authorizedTunEnable,
    ),
    systemUiOverlayStyleStateProvider.overrideWithBuild(
      (_, _) => appState.systemUiOverlayStyle,
    ),
    coreStatusProvider.overrideWithBuild((_, _) => appState.coreStatus),
  ];
}
