import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/clash_config.freezed.dart';

part 'generated/clash_config.g.dart';

const defaultClashConfig = PatchClashConfig();

const defaultTun = Tun();
const defaultDns = Dns();
const defaultNtp = Ntp();
const defaultSnifferSniff = {
  'HTTP': SnifferConfig(ports: ['80', '8080-8880'], overrideDest: true),
  'TLS': SnifferConfig(ports: ['443', '8443']),
  'QUIC': SnifferConfig(ports: ['443', '8443']),
};
const defaultSniffer = Sniffer();
const defaultGeoXUrl = {
  GeoResource.MMDB:
      'https://github.com/MetaCubeX/meta-rules-dat/releases/download/latest/geoip.metadb',
  GeoResource.ASN:
      'https://github.com/MetaCubeX/meta-rules-dat/releases/download/latest/GeoLite2-ASN.mmdb',
  GeoResource.GEOIP:
      'https://github.com/MetaCubeX/meta-rules-dat/releases/download/latest/geoip.dat',
  GeoResource.GEOSITE:
      'https://github.com/MetaCubeX/meta-rules-dat/releases/download/latest/geosite.dat',
};

const defaultMixedPort = 7890;
const defaultKeepAliveInterval = 30;
const defaultKeepAliveIdle = 600;
const defaultTunMtu = 9000;

const defaultBypassPrivateRouteAddress = [
  '1.0.0.0/8',
  '2.0.0.0/7',
  '4.0.0.0/6',
  '8.0.0.0/7',
  '11.0.0.0/8',
  '12.0.0.0/6',
  '16.0.0.0/4',
  '32.0.0.0/3',
  '64.0.0.0/3',
  '96.0.0.0/4',
  '112.0.0.0/5',
  '120.0.0.0/6',
  '124.0.0.0/7',
  '126.0.0.0/8',
  '128.0.0.0/3',
  '160.0.0.0/5',
  '168.0.0.0/8',
  '169.0.0.0/9',
  '169.128.0.0/10',
  '169.192.0.0/11',
  '169.224.0.0/12',
  '169.240.0.0/13',
  '169.248.0.0/14',
  '169.252.0.0/15',
  '169.255.0.0/16',
  '170.0.0.0/7',
  '172.0.0.0/12',
  '172.32.0.0/11',
  '172.64.0.0/10',
  '172.128.0.0/9',
  '173.0.0.0/8',
  '174.0.0.0/7',
  '176.0.0.0/4',
  '192.0.0.0/9',
  '192.128.0.0/11',
  '192.160.0.0/13',
  '192.169.0.0/16',
  '192.170.0.0/15',
  '192.172.0.0/14',
  '192.176.0.0/12',
  '192.192.0.0/10',
  '193.0.0.0/8',
  '194.0.0.0/7',
  '196.0.0.0/6',
  '200.0.0.0/5',
  '208.0.0.0/4',
  '240.0.0.0/5',
  '248.0.0.0/6',
  '252.0.0.0/7',
  '254.0.0.0/8',
  '255.0.0.0/9',
  '255.128.0.0/10',
  '255.192.0.0/11',
  '255.224.0.0/12',
  '255.240.0.0/13',
  '255.248.0.0/14',
  '255.252.0.0/15',
  '255.254.0.0/16',
  '255.255.0.0/17',
  '255.255.128.0/18',
  '255.255.192.0/19',
  '255.255.224.0/20',
  '255.255.240.0/21',
  '255.255.248.0/22',
  '255.255.252.0/23',
  '255.255.254.0/24',
  '255.255.255.0/25',
  '255.255.255.128/26',
  '255.255.255.192/27',
  '255.255.255.224/28',
  '255.255.255.240/29',
  '255.255.255.248/30',
  '255.255.255.252/31',
  '255.255.255.254/32',
  '::/1',
  '8000::/2',
  'c000::/3',
  'e000::/4',
  'f000::/5',
  'f800::/6',
  'fe00::/9',
  'fec0::/10',
];

@freezed
abstract class ProxyGroup with _$ProxyGroup {
  const factory ProxyGroup({
    int? profileId,
    @JsonKey(fromJson: Snowflake.buildId) required int id,
    required String name,
    @JsonKey(unknownEnumValue: GroupType.Selector) required GroupType type,
    List<String>? proxies,
    List<String>? use,
    int? interval,
    bool? lazy,
    @JsonKey(name: 'disable-udp') bool? disableUDP,
    String? url,
    int? timeout,
    @JsonKey(name: 'max-failed-times') int? maxFailedTimes,
    String? filter,
    @JsonKey(name: 'exclude-filter') String? excludeFilter,
    @JsonKey(name: 'exclude-type') String? excludeType,
    @JsonKey(name: 'expected-status') String? expectedStatus,
    @JsonKey(name: 'include-all') bool? includeAll,
    @JsonKey(name: 'include-all-proxies') bool? includeAllProxies,
    @JsonKey(name: 'include-all-providers') bool? includeAllProviders,
    bool? hidden,
    String? icon,
    String? order,
  }) = _ProxyGroup;

  factory ProxyGroup.fromJson(Map<String, Object?> json) =>
      _$ProxyGroupFromJson(json);
}

@freezed
abstract class Proxy with _$Proxy {
  const factory Proxy({
    required String name,
    required String type,
    String? now,
    @Default(false) bool udp,
    @Default(false) bool uot,
    @Default(false) bool xudp,
    @Default(false) bool tfo,
    @Default(false) bool mptcp,
    @JsonKey(fromJson: _parseSmux) @Default(false) bool smux,
    @Default('') String interface,
    @JsonKey(name: 'routing-mark') @Default(0) int routingMark,
    @JsonKey(name: 'provider-name') @Default('') String providerName,
    @JsonKey(name: 'dialer-proxy') @Default('') String dialerProxy,
  }) = _Proxy;

  factory Proxy.fromJson(Map<String, Object?> json) => _$ProxyFromJson(json);
}

// The core reports smux as a bool, while profile YAML parsed into the same
// model carries it as an options map.
bool _parseSmux(Object? value) {
  if (value is Map) return value['enabled'] == true;
  return value == true;
}

@freezed
abstract class CustomOverwriteDate with _$CustomOverwriteDate {
  const factory CustomOverwriteDate({
    @Default(false) bool loaded,
    @Default([]) List<String> proxyNames,
    @Default({}) Map<String, String> proxyTypes,
    @Default([]) List<ProxyGroup> proxyGroups,
    @Default({}) Set<String> proxyProviders,
    @Default({}) Set<String> ruleTargets,
    @Default({}) Set<String> subRules,
  }) = _CustomOverwriteDate;
}

@freezed
abstract class CustomOverwriteSelectorState
    with _$CustomOverwriteSelectorState {
  const factory CustomOverwriteSelectorState({
    required bool loaded,
    required List<Proxy> proxies,
    required List<String> subRules,
    required List<String> proxyProviders,
  }) = _CustomOverwriteSelectorState;
}

@freezed
abstract class RuleTargetsSelectorState with _$RuleTargetsSelectorState {
  const factory RuleTargetsSelectorState({
    required bool loaded,
    required Set<String> ruleTargets,
    required Set<String> subRules,
  }) = _RuleTargetsSelectorState;
}

@freezed
abstract class OverwriteIncludeSelectorState
    with _$OverwriteIncludeSelectorState {
  const factory OverwriteIncludeSelectorState({
    required bool includeAll,
    required List<String> names,
  }) = _OverwriteIncludeSelectorState;
}

@freezed
abstract class RuleProvider with _$RuleProvider {
  const factory RuleProvider({required String name}) = _RuleProvider;

  factory RuleProvider.fromJson(Map<String, Object?> json) =>
      _$RuleProviderFromJson(json);
}

@freezed
abstract class ProxyProvider with _$ProxyProvider {
  const factory ProxyProvider({required String name}) = _ProxyProvider;

  factory ProxyProvider.fromJson(Map<String, Object?> json) =>
      _$ProxyProviderFromJson(json);
}

@freezed
abstract class Sniffer with _$Sniffer {
  const factory Sniffer({
    @Default(false) bool enable,
    @Default(true) @JsonKey(name: 'override-destination') bool overrideDest,
    @Default([]) List<String> sniffing,
    @Default([]) @JsonKey(name: 'force-domain') List<String> forceDomain,
    @Default([]) @JsonKey(name: 'skip-src-address') List<String> skipSrcAddress,
    @Default([]) @JsonKey(name: 'skip-dst-address') List<String> skipDstAddress,
    @Default([]) @JsonKey(name: 'skip-domain') List<String> skipDomain,
    @Default([])
    @JsonKey(name: 'port-whitelist', fromJson: _formJsonPorts)
    List<String> port,
    @Default(true) @JsonKey(name: 'force-dns-mapping') bool forceDnsMapping,
    @Default(true) @JsonKey(name: 'parse-pure-ip') bool parsePureIp,
    @Default(defaultSnifferSniff) Map<String, SnifferConfig> sniff,
  }) = _Sniffer;

  factory Sniffer.fromJson(Map<String, Object?> json) =>
      _$SnifferFromJson(json);

  factory Sniffer.safeSnifferFromJson(Map<String, Object?> json) {
    return decodeOrRestoreDefault(
      'sniffer config',
      () => Sniffer.fromJson(json),
      () => defaultSniffer,
    );
  }
}

List<String> _formJsonPorts(List? ports) {
  return ports?.map((item) => item.toString()).toList() ?? [];
}

@freezed
abstract class SnifferConfig with _$SnifferConfig {
  const factory SnifferConfig({
    @Default([]) @JsonKey(fromJson: _formJsonPorts) List<String> ports,
    @JsonKey(name: 'override-destination') bool? overrideDest,
  }) = _SnifferConfig;

  factory SnifferConfig.fromJson(Map<String, Object?> json) =>
      _$SnifferConfigFromJson(json);
}

@freezed
abstract class Tun with _$Tun {
  const factory Tun({
    @Default(false) bool enable,
    @Default(appName) String device,
    @Default(defaultTunMtu) int mtu,
    @JsonKey(name: 'auto-route') @Default(false) bool autoRoute,
    @Default(TunStack.mips)
    @JsonKey(unknownEnumValue: TunStack.mips)
    TunStack stack,
    @JsonKey(name: 'recvmsgx') @Default(true) bool recvMsgX,
    @JsonKey(name: 'sendmsgx') @Default(true) bool sendMsgX,
    @Default(TunDnsMode.hijack)
    @JsonKey(name: 'dns-mode', unknownEnumValue: TunDnsMode.hijack)
    TunDnsMode dnsMode,
    @JsonKey(name: 'dns-hijack') @Default([]) List<String> dnsHijack,
    @JsonKey(name: 'route-address') @Default([]) List<String> routeAddress,
    @JsonKey(name: 'strict-route') @Default(false) bool strictRoute,
    @JsonKey(name: 'disable-icmp-forwarding')
    @Default(false)
    bool disableIcmpForwarding,
    @JsonKey(name: 'endpoint-independent-nat')
    @Default(false)
    bool endpointIndependentNat,
    @Default(TunCongestionController.cubic)
    @JsonKey(
      name: 'congestion-controller',
      unknownEnumValue: TunCongestionController.cubic,
    )
    TunCongestionController congestionController,
    @JsonKey(name: 'forward-multicast') @Default(false) bool forwardMulticast,
    // Null leaves the profile's own value in place when the TUN map is merged.
    @JsonKey(name: 'auto-detect-interface', includeIfNull: false)
    bool? autoDetectInterface,
    @JsonKey(name: 'gso', includeIfNull: false) bool? gso,
    @JsonKey(name: 'gso-max-size', includeIfNull: false) int? gsoMaxSize,
    @JsonKey(name: 'multi-queue', includeIfNull: false) bool? multiQueue,
    @JsonKey(name: 'inet6-address', includeIfNull: false)
    List<String>? inet6Address,
    @JsonKey(name: 'loopback-address', includeIfNull: false)
    List<String>? loopbackAddress,
    @JsonKey(name: 'route-exclude-address', includeIfNull: false)
    List<String>? routeExcludeAddress,
    @JsonKey(name: 'route-address-set', includeIfNull: false)
    List<String>? routeAddressSet,
    @JsonKey(name: 'route-exclude-address-set', includeIfNull: false)
    List<String>? routeExcludeAddressSet,
    @JsonKey(name: 'auto-redirect', includeIfNull: false) bool? autoRedirect,
    @JsonKey(name: 'auto-redirect-input-mark', includeIfNull: false)
    int? autoRedirectInputMark,
    @JsonKey(name: 'auto-redirect-output-mark', includeIfNull: false)
    int? autoRedirectOutputMark,
    @JsonKey(
      name: 'auto-redirect-iproute2-fallback-rule-index',
      includeIfNull: false,
    )
    int? autoRedirectIproute2FallbackRuleIndex,
    @JsonKey(name: 'iproute2-table-index', includeIfNull: false)
    int? iproute2TableIndex,
    @JsonKey(name: 'iproute2-rule-index', includeIfNull: false)
    int? iproute2RuleIndex,
    @JsonKey(name: 'include-interface', includeIfNull: false)
    List<String>? includeInterface,
    @JsonKey(name: 'exclude-interface', includeIfNull: false)
    List<String>? excludeInterface,
    @JsonKey(name: 'include-uid', includeIfNull: false) List<int>? includeUid,
    @JsonKey(name: 'include-uid-range', includeIfNull: false)
    List<String>? includeUidRange,
    @JsonKey(name: 'exclude-uid', includeIfNull: false) List<int>? excludeUid,
    @JsonKey(name: 'exclude-uid-range', includeIfNull: false)
    List<String>? excludeUidRange,
    @JsonKey(name: 'exclude-src-port', includeIfNull: false)
    List<int>? excludeSrcPort,
    @JsonKey(name: 'exclude-src-port-range', includeIfNull: false)
    List<String>? excludeSrcPortRange,
    @JsonKey(name: 'exclude-dst-port', includeIfNull: false)
    List<int>? excludeDstPort,
    @JsonKey(name: 'exclude-dst-port-range', includeIfNull: false)
    List<String>? excludeDstPortRange,
    @JsonKey(name: 'include-mac-address', includeIfNull: false)
    List<String>? includeMacAddress,
    @JsonKey(name: 'exclude-mac-address', includeIfNull: false)
    List<String>? excludeMacAddress,
    @JsonKey(name: 'udp-timeout', includeIfNull: false) int? udpTimeout,
    @JsonKey(name: 'icmp-timeout', includeIfNull: false) int? icmpTimeout,
  }) = _Tun;

  factory Tun.fromJson(Map<String, Object?> json) => _$TunFromJson(json);

  factory Tun.safeFormJson(Map<String, Object?>? json) {
    if (json == null) {
      return defaultTun;
    }
    return decodeOrRestoreDefault(
      'tun config',
      () => Tun.fromJson(json),
      () => defaultTun,
    );
  }
}

extension TunExt on Tun {
  /// Hot updates cannot restore a profile value, so changes here force a reload.
  String get profileOverrideKeys {
    final baseKeys = defaultTun.toJson().keys.toSet();
    return (toJson().keys.where((key) => !baseKeys.contains(key)).toList()
          ..sort())
        .join(',');
  }

  Tun withoutProfileOverrides() {
    final baseKeys = defaultTun.toJson().keys.toSet();
    return Tun.fromJson(
      toJson()..removeWhere((key, _) => !baseKeys.contains(key)),
    );
  }

  List<String> resolveRouteAddress(RouteMode routeMode) =>
      routeMode == RouteMode.bypassPrivate
      ? defaultBypassPrivateRouteAddress
      : routeAddress;

  Tun getRealTun(RouteMode routeMode, {required bool desktopAutoRoute}) {
    final mRouteAddress = resolveRouteAddress(routeMode);
    return switch (system.isDesktop) {
      true => copyWith(autoRoute: desktopAutoRoute),
      false => copyWith(
        autoRoute: mRouteAddress.isEmpty ? true : false,
        routeAddress: mRouteAddress,
      ),
    };
  }
}

@freezed
abstract class FallbackFilter with _$FallbackFilter {
  const factory FallbackFilter({
    @Default(true) bool geoip,
    @Default('CN') @JsonKey(name: 'geoip-code') String geoipCode,
    @Default([]) List<String> geosite,
    @Default(['240.0.0.0/4']) List<String> ipcidr,
    @Default(['+.google.com', '+.facebook.com', '+.youtube.com'])
    List<String> domain,
  }) = _FallbackFilter;

  factory FallbackFilter.fromJson(Map<String, Object?> json) =>
      _$FallbackFilterFromJson(json);
}

@freezed
abstract class Dns with _$Dns {
  const factory Dns({
    @Default(true) bool enable,
    @Default('0.0.0.0:1053') String listen,
    @Default(false) @JsonKey(name: 'prefer-h3') bool preferH3,
    @Default(true) @JsonKey(name: 'use-hosts') bool useHosts,
    @Default(true) @JsonKey(name: 'use-system-hosts') bool useSystemHosts,
    @Default(false) @JsonKey(name: 'respect-rules') bool respectRules,
    @Default(false) bool ipv6,
    @Default(['223.5.5.5'])
    @JsonKey(name: 'default-nameserver')
    List<String> defaultNameserver,
    @Default(DnsMode.fakeIp)
    @JsonKey(name: 'enhanced-mode', unknownEnumValue: DnsMode.fakeIp)
    DnsMode enhancedMode,
    @Default('198.18.0.1/16')
    @JsonKey(name: 'fake-ip-range')
    String fakeIpRange,
    @Default(['+.local', '+.lan'])
    @JsonKey(name: 'fake-ip-filter')
    List<String> fakeIpFilter,
    @Default({'geosite:cn': 'https://doh.pub/dns-query'})
    @JsonKey(name: 'nameserver-policy')
    Map<String, String> nameserverPolicy,
    @Default(['https://doh.pub/dns-query', 'https://dns.alidns.com/dns-query'])
    List<String> nameserver,
    @Default(['tls://8.8.4.4', 'tls://1.1.1.1']) List<String> fallback,
    @Default({})
    @JsonKey(name: 'proxy-server-nameserver-policy')
    Map<String, String> proxyServerNameserverPolicy,
    @Default(['https://doh.pub/dns-query'])
    @JsonKey(name: 'proxy-server-nameserver')
    List<String> proxyServerNameserver,
    @Default(FallbackFilter())
    @JsonKey(name: 'fallback-filter')
    FallbackFilter fallbackFilter,
  }) = _Dns;

  factory Dns.fromJson(Map<String, Object?> json) => _$DnsFromJson(json);

  factory Dns.safeDnsFromJson(Map<String, Object?> json) {
    return decodeOrRestoreDefault(
      'dns config',
      () => Dns.fromJson(json),
      () => const Dns(),
    );
  }
}

@freezed
abstract class Rule with _$Rule {
  const factory Rule({
    @Default(-1) int id,
    @Default(RuleAction.DOMAIN)
    @JsonKey(unknownEnumValue: RuleAction.DOMAIN)
    RuleAction ruleAction,
    String? content,
    String? ruleTarget,
    String? ruleProvider,
    String? subRule,
    @Default(false) bool noResolve,
    @Default(false) bool src,
    String? order,
  }) = _Rule;

  factory Rule.init() {
    return Rule(
      ruleAction: RuleAction.DOMAIN,
      ruleTarget: RuleTarget.DIRECT.name,
    );
  }

  // Mirrors mihomo's ParseRulePayload with needTarget set.
  factory Rule.parse(String value, {int? id}) {
    id ??= snowflake.id;
    final fields = value.split(',').map((item) => item.trim()).toList();
    final type = fields.first.toUpperCase();
    if (type.isEmpty) {
      return Rule(
        id: id,
        ruleAction: RuleAction.DOMAIN,
        ruleTarget: RuleTarget.DIRECT.name,
      );
    }
    final action = RuleAction.values.firstWhere(
      (item) => item.value == type,
      orElse: () => RuleAction.DOMAIN,
    );
    final rest = fields.sublist(1);
    String? payload;
    String? target;
    var params = const <String>[];
    if (action == RuleAction.MATCH) {
      target = rest.firstOrNull;
    } else if (action.hasCommaPayload) {
      target = rest.lastOrNull;
      payload = rest.length > 1
          ? rest.sublist(0, rest.length - 1).join(',')
          : null;
    } else {
      payload = rest.elementAtOrNull(0);
      target = rest.elementAtOrNull(1);
      params = rest.skip(2).toList();
    }
    payload = payload?.isNotEmpty == true ? payload : null;
    target = target?.isNotEmpty == true ? target : null;

    return Rule(
      id: id,
      ruleAction: action,
      content: action == RuleAction.RULE_SET ? null : payload,
      ruleProvider: action == RuleAction.RULE_SET ? payload : null,
      ruleTarget: action == RuleAction.SUB_RULE ? null : target,
      subRule: action == RuleAction.SUB_RULE ? target : null,
      src: params.contains('src'),
      noResolve: params.contains('no-resolve'),
    );
  }

  factory Rule.fromJson(Map<String, Object?> json) => _$RuleFromJson(json);
}

extension RuleExt on Rule {
  Rule autoOrder(Rule rule, String? a, String? b) {
    final newRule = rule.order?.isNotEmpty != true
        ? rule.copyWith(order: indexing.generateKeyBetween(a, b))
        : rule;
    return newRule;
  }

  String? get realContent {
    return switch (ruleAction) {
      RuleAction.MATCH => null,
      RuleAction.RULE_SET => ruleProvider,
      _ => content,
    };
  }

  String? get realTarget {
    return switch (ruleAction == RuleAction.SUB_RULE) {
      true => subRule,
      false => ruleTarget,
    };
  }

  String? targetErrorTip(String invalidSubRuleTip, String invalidPolicyTip) {
    return switch (ruleAction == RuleAction.SUB_RULE) {
      true => invalidSubRuleTip,
      false => invalidPolicyTip,
    };
  }

  String get rawValue {
    final content = realContent;
    final target = realTarget;
    return [
      ruleAction.value,
      if (content?.isNotEmpty == true) content!,
      if (target?.isNotEmpty == true) target!,
      if (ruleAction.hasParams) ...[
        if (src) 'src',
        if (noResolve) 'no-resolve',
      ],
    ].join(',');
  }
}

List<Rule> _genRules(List<dynamic>? rules) {
  if (rules == null) {
    return [];
  }
  return rules.map((item) => Rule.parse(item)).toList();
}

List<String> _genList(Map<String, dynamic> json) {
  return json.entries.map((entry) => entry.key).toList();
}

@freezed
abstract class ClashConfig with _$ClashConfig {
  const factory ClashConfig({
    @Default([]) @JsonKey(name: 'proxy-groups') List<ProxyGroup> proxyGroups,
    @JsonKey(fromJson: _genRules) @Default([]) List<Rule> rules,
    @Default([]) List<Proxy> proxies,
    @JsonKey(name: 'proxy-providers', fromJson: _genList)
    @Default([])
    List<String> proxyProviders,
    @JsonKey(name: 'rule-providers', fromJson: _genList)
    @Default([])
    List<String> ruleProviders,
    @JsonKey(name: 'sub-rules', fromJson: _genList)
    @Default([])
    List<String> subRules,
    @Default({}) Map<String, String> proxyTypeMap,
  }) = _ClashConfig;

  factory ClashConfig.fromJson(Map<String, Object?> json) =>
      _$ClashConfigFromJson(json);
}

extension GeoResourceUrlMapExt on Map<GeoResource, String> {
  Map<String, String> get raw =>
      map((key, value) => MapEntry(key.configKey, value));
}

Map<GeoResource, String> _geoXUrlFromJson(Map<String, Object?>? json) {
  if (json == null) {
    return defaultGeoXUrl;
  }
  return json.map(
    (key, value) => MapEntry(GeoResource.fromJson(key), value as String),
  );
}

Map<String, String> _geoXUrlToJson(Map<GeoResource, String> value) {
  return value.raw;
}

@freezed
abstract class Ntp with _$Ntp {
  const factory Ntp({
    @Default(false) bool enable,
    @Default('time.apple.com') String server,
    @Default(123) int port,
    @Default(30) int interval,
    @Default('') @JsonKey(name: 'dialer-proxy') String dialerProxy,
    @Default(false) @JsonKey(name: 'write-to-system') bool writeToSystem,
  }) = _Ntp;

  factory Ntp.fromJson(Map<String, Object?> json) => _$NtpFromJson(json);

  factory Ntp.safeNtpFromJson(Map<String, Object?> json) {
    return decodeOrRestoreDefault(
      'ntp config',
      () => Ntp.fromJson(json),
      () => const Ntp(),
    );
  }
}

@freezed
abstract class PatchClashConfig with _$PatchClashConfig {
  const factory PatchClashConfig({
    @Default(defaultMixedPort) @JsonKey(name: 'mixed-port') int mixedPort,
    @Default(0) @JsonKey(name: 'socks-port') int socksPort,
    @Default(0) @JsonKey(name: 'port') int port,
    @Default(0) @JsonKey(name: 'redir-port') int redirPort,
    @Default(0) @JsonKey(name: 'tproxy-port') int tproxyPort,
    @Default(Mode.rule) @JsonKey(unknownEnumValue: Mode.rule) Mode mode,
    @Default(false) @JsonKey(name: 'allow-lan') bool allowLan,
    @Default(LogLevel.info)
    @JsonKey(name: 'log-level', unknownEnumValue: LogLevel.error)
    LogLevel logLevel,
    @Default(false) bool ipv6,
    @Default(FindProcessMode.strict)
    @JsonKey(
      name: 'find-process-mode',
      unknownEnumValue: FindProcessMode.strict,
    )
    FindProcessMode findProcessMode,
    @Default(InterfaceNameMode.clear)
    @JsonKey(
      name: 'interface-name-mode',
      unknownEnumValue: InterfaceNameMode.clear,
    )
    InterfaceNameMode interfaceNameMode,
    @Default('') @JsonKey(name: 'interface-name') String interfaceName,
    @Default(defaultKeepAliveInterval)
    @JsonKey(name: 'keep-alive-interval')
    int keepAliveInterval,
    @Default(true) @JsonKey(name: 'unified-delay') bool unifiedDelay,
    @Default(true) @JsonKey(name: 'tcp-concurrent') bool tcpConcurrent,
    @Default(defaultTun) @JsonKey(fromJson: Tun.safeFormJson) Tun tun,
    @Default(defaultDns) @JsonKey(fromJson: Dns.safeDnsFromJson) Dns dns,
    @Default(defaultNtp) @JsonKey(fromJson: Ntp.safeNtpFromJson) Ntp ntp,
    @Default(defaultSniffer)
    @JsonKey(fromJson: Sniffer.safeSnifferFromJson)
    Sniffer sniffer,
    @Default(defaultGeoXUrl)
    @JsonKey(
      name: 'geox-url',
      fromJson: _geoXUrlFromJson,
      toJson: _geoXUrlToJson,
    )
    Map<GeoResource, String> geoXUrl,
    @Default(GeodataLoader.memconservative)
    @JsonKey(
      name: 'geodata-loader',
      unknownEnumValue: GeodataLoader.memconservative,
    )
    GeodataLoader geodataLoader,
    @Default(GeositeMatcher.succinct)
    @JsonKey(name: 'geosite-matcher', unknownEnumValue: GeositeMatcher.succinct)
    GeositeMatcher geositeMatcher,
    @JsonKey(name: 'global-ua') String? globalUa,
    @Default('')
    @JsonKey(name: 'external-controller')
    String externalController,
    @Default('') String secret,
    @Default({}) Map<String, String> hosts,
    @Default(false) @JsonKey(name: 'geo-auto-update') bool geoAutoUpdate,
    @Default(24) @JsonKey(name: 'geo-update-interval') int geoUpdateInterval,
  }) = _PatchClashConfig;

  factory PatchClashConfig.fromJson(Map<String, Object?> json) =>
      _$PatchClashConfigFromJson(json);

  factory PatchClashConfig.safeFormJson(Map<String, Object?>? json) {
    if (json == null) {
      return defaultClashConfig;
    }
    return decodeOrRestoreDefault(
      'clash config',
      () => PatchClashConfig.fromJson(json),
      () => defaultClashConfig,
    );
  }
}
