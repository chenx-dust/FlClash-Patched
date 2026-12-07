// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(code) =>
      "Windows refused to run FlClashCore.exe (error ${code}). An app control policy such as Smart App Control or AppLocker blocks unsigned programs; allow FlClash in that policy or turn it off, then try again.";

  static String m1(url) => "Do you want to create a profile from ${url}?";

  static String m2(count) =>
      "${Intl.plural(count, one: '1 day ago', other: '${count} days ago')}";

  static String m3(label) =>
      "Are you sure you want to delete the selected ${label}?";

  static String m4(label) => "Are you sure you want to delete this ${label}?";

  static String m5(label) => "${label} details";

  static String m6(label) => "${label} cannot be empty";

  static String m7(count) =>
      "${Intl.plural(count, one: '1 entry', other: '${count} entries')}";

  static String m8(label) => "${label} already exists";

  static String m9(name) => "${name} is already up to date";

  static String m10(name) => "${name} updated";

  static String m11(name) => "Updating ${name}...";

  static String m12(action) =>
      "Already used by \"${action}\". Saving moves it here.";

  static String m13(modifiers) => "Include at least one of ${modifiers}";

  static String m14(count) =>
      "${Intl.plural(count, one: '1 hour ago', other: '${count} hours ago')}";

  static String m15(count) =>
      "${Intl.plural(count, one: '1 hour', other: '${count} hours')}";

  static String m16(target) => "${target} is an invalid policy";

  static String m17(proxyName) => "${proxyName} is an invalid proxy";

  static String m18(providerName) =>
      "${providerName} is an invalid proxy provider";

  static String m19(subRule) => "${subRule} is an invalid SUB_RULE";

  static String m20(appName) =>
      "1. Open System Settings > Privacy & Security\n2. Choose Location Services\n3. Find and check ${appName} in the list\n\nWhen you are done, return to the app to continue. Thank you for your cooperation.";

  static String m21(label, max) => "${label} must be at most ${max} characters";

  static String m22(count) =>
      "${Intl.plural(count, one: '1 minute ago', other: '${count} minutes ago')}";

  static String m23(count) =>
      "${Intl.plural(count, one: '1 month ago', other: '${count} months ago')}";

  static String m24(label) => "No ${label} yet";

  static String m25(label) => "${label} must be a number";

  static String m26(label) =>
      "${label} must be between 1024 and 49151, 0 to disable";

  static String m27(count) =>
      "${Intl.plural(count, one: '1 proxy', other: '${count} proxies')}";

  static String m28(maximum) => "Enter an integer between 0 and ${maximum}.";

  static String m29(count) =>
      "${Intl.plural(count, one: '1 rule', other: '${count} rules')}";

  static String m30(count) =>
      "${Intl.plural(count, one: '1 second', other: '${count} seconds')}";

  static String m31(count) => "${count} selected";

  static String m32(interval, idleInterval) =>
      "${interval} · Idle ${idleInterval}";

  static String m33(interval) => "${interval} · Idle disabled";

  static String m34(label) => "${label} must be a URL";

  static String m35(count) =>
      "${Intl.plural(count, one: '1 year ago', other: '${count} years ago')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("About"),
    "accessControl": MessageLookupByLibrary.simpleMessage("Access control"),
    "accessControlAllowDesc": MessageLookupByLibrary.simpleMessage(
      "Only selected apps go through the VPN",
    ),
    "accessControlDesc": MessageLookupByLibrary.simpleMessage(
      "Control which apps use the proxy",
    ),
    "accessControlDisabledDesc": MessageLookupByLibrary.simpleMessage(
      "App access control is disabled",
    ),
    "accessControlNotAllowDesc": MessageLookupByLibrary.simpleMessage(
      "Selected apps are excluded from the VPN",
    ),
    "accessControlSettings": MessageLookupByLibrary.simpleMessage(
      "Access control settings",
    ),
    "accessDenied": MessageLookupByLibrary.simpleMessage("Access denied"),
    "account": MessageLookupByLibrary.simpleMessage("Account"),
    "action": MessageLookupByLibrary.simpleMessage("Action"),
    "actionDirectMode": MessageLookupByLibrary.simpleMessage("Direct mode"),
    "actionGlobalMode": MessageLookupByLibrary.simpleMessage("Global mode"),
    "actionMode": MessageLookupByLibrary.simpleMessage("Switch mode"),
    "actionProxy": MessageLookupByLibrary.simpleMessage("System proxy"),
    "actionRuleMode": MessageLookupByLibrary.simpleMessage("Rule mode"),
    "actionStart": MessageLookupByLibrary.simpleMessage("Start/Stop"),
    "actionTun": MessageLookupByLibrary.simpleMessage("TUN"),
    "actionView": MessageLookupByLibrary.simpleMessage("Show/Hide"),
    "add": MessageLookupByLibrary.simpleMessage("Add"),
    "addProfile": MessageLookupByLibrary.simpleMessage("Add profile"),
    "addProxies": MessageLookupByLibrary.simpleMessage("Add proxies"),
    "addProxyGroup": MessageLookupByLibrary.simpleMessage("Add proxy group"),
    "addProxyProviders": MessageLookupByLibrary.simpleMessage(
      "Add proxy providers",
    ),
    "addRule": MessageLookupByLibrary.simpleMessage("Add rule"),
    "addSsid": MessageLookupByLibrary.simpleMessage("Add SSID"),
    "addWidget": MessageLookupByLibrary.simpleMessage("Add widget"),
    "addedRules": MessageLookupByLibrary.simpleMessage("Added rules"),
    "additionalParameters": MessageLookupByLibrary.simpleMessage(
      "Additional parameters",
    ),
    "address": MessageLookupByLibrary.simpleMessage("Address"),
    "addressHelp": MessageLookupByLibrary.simpleMessage(
      "WebDAV server address",
    ),
    "addressTip": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid WebDAV address",
    ),
    "advancedConfig": MessageLookupByLibrary.simpleMessage(
      "Advanced configuration",
    ),
    "advancedConfigDesc": MessageLookupByLibrary.simpleMessage(
      "Provides diverse configuration options",
    ),
    "ageKeyGenerateTitle": MessageLookupByLibrary.simpleMessage(
      "Age Key Generation",
    ),
    "ageKeyPairGeneratedSuccess": MessageLookupByLibrary.simpleMessage(
      "X25519 key pair generated, please keep it safe",
    ),
    "agePrivateKeyLabel": MessageLookupByLibrary.simpleMessage(
      "Age Private Key",
    ),
    "agePrivateKeyRequired": MessageLookupByLibrary.simpleMessage(
      "Please enter a correct Age private key first",
    ),
    "agePublicKeyLabel": MessageLookupByLibrary.simpleMessage("Age Public Key"),
    "ageSecretKeyInvalidValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid Age secret key (must start with AGE-SECRET-KEY-)",
    ),
    "ageSecretKeyOptional": MessageLookupByLibrary.simpleMessage(
      "Age Secret Key (Optional)",
    ),
    "agree": MessageLookupByLibrary.simpleMessage("Agree"),
    "allData": MessageLookupByLibrary.simpleMessage("All data"),
    "allPorts": MessageLookupByLibrary.simpleMessage("All ports"),
    "allowBypass": MessageLookupByLibrary.simpleMessage(
      "Allow apps to bypass VPN",
    ),
    "allowBypassDesc": MessageLookupByLibrary.simpleMessage(
      "When enabled, some apps can bypass the VPN",
    ),
    "allowLan": MessageLookupByLibrary.simpleMessage("Allow LAN"),
    "allowLanAccess": MessageLookupByLibrary.simpleMessage("Allow LAN access"),
    "allowLanAccessDesc": MessageLookupByLibrary.simpleMessage(
      "Allow access to the external controller from the LAN",
    ),
    "allowLanDesc": MessageLookupByLibrary.simpleMessage(
      "Allow proxy access over the LAN",
    ),
    "alwaysOn": MessageLookupByLibrary.simpleMessage("Always on"),
    "alwaysOnDesc": MessageLookupByLibrary.simpleMessage(
      "Keep VPN connected under any network conditions",
    ),
    "answers": MessageLookupByLibrary.simpleMessage("Answers"),
    "app": MessageLookupByLibrary.simpleMessage("App"),
    "appAccessControl": MessageLookupByLibrary.simpleMessage(
      "App access control",
    ),
    "appendSystemDns": MessageLookupByLibrary.simpleMessage(
      "Append system DNS",
    ),
    "appendSystemDnsTip": MessageLookupByLibrary.simpleMessage(
      "Force-append the system DNS to the configuration",
    ),
    "application": MessageLookupByLibrary.simpleMessage("Application"),
    "applicationDesc": MessageLookupByLibrary.simpleMessage(
      "Adjust application settings",
    ),
    "ascending": MessageLookupByLibrary.simpleMessage("Ascending"),
    "authentication": MessageLookupByLibrary.simpleMessage("Authentication"),
    "authenticationDesc": MessageLookupByLibrary.simpleMessage(
      "Require credentials on the local proxy port to keep other local apps from using it",
    ),
    "authenticationSystemProxyDesc": MessageLookupByLibrary.simpleMessage(
      "Not applied while authentication is enabled",
    ),
    "authorize": MessageLookupByLibrary.simpleMessage("Authorize"),
    "authorized": MessageLookupByLibrary.simpleMessage("Authorized"),
    "auto": MessageLookupByLibrary.simpleMessage("Auto"),
    "autoCheckUpdate": MessageLookupByLibrary.simpleMessage(
      "Auto check for updates",
    ),
    "autoCheckUpdateDesc": MessageLookupByLibrary.simpleMessage(
      "Check for updates automatically when the app starts",
    ),
    "autoCloseConnections": MessageLookupByLibrary.simpleMessage(
      "Auto close connections",
    ),
    "autoCloseConnectionsDesc": MessageLookupByLibrary.simpleMessage(
      "Close connections automatically after switching nodes",
    ),
    "autoLaunch": MessageLookupByLibrary.simpleMessage("Auto launch"),
    "autoLaunchDesc": MessageLookupByLibrary.simpleMessage(
      "Launch automatically at system startup",
    ),
    "autoRun": MessageLookupByLibrary.simpleMessage("Auto run"),
    "autoRunDesc": MessageLookupByLibrary.simpleMessage(
      "Run automatically when the app opens",
    ),
    "autoUpdate": MessageLookupByLibrary.simpleMessage("Auto update"),
    "autoUpdateInterval": MessageLookupByLibrary.simpleMessage(
      "Auto-update interval (minutes)",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Back"),
    "backToDashboard": MessageLookupByLibrary.simpleMessage(
      "Back to dashboard",
    ),
    "backToDashboardDesc": MessageLookupByLibrary.simpleMessage(
      "Return to the dashboard before exiting",
    ),
    "backup": MessageLookupByLibrary.simpleMessage("Backup"),
    "backupAndRestore": MessageLookupByLibrary.simpleMessage(
      "Backup and restore",
    ),
    "backupAndRestoreDesc": MessageLookupByLibrary.simpleMessage(
      "Sync data via WebDAV or files",
    ),
    "backupDateDescription": MessageLookupByLibrary.simpleMessage(
      "Local date (YYYY-MM-DD)",
    ),
    "backupPlatformDescription": MessageLookupByLibrary.simpleMessage(
      "Current platform",
    ),
    "backupSuccess": MessageLookupByLibrary.simpleMessage("Backup successful"),
    "backupTimeDescription": MessageLookupByLibrary.simpleMessage(
      "Local time (HHmmss)",
    ),
    "backupVersionDescription": MessageLookupByLibrary.simpleMessage(
      "Application version",
    ),
    "basicConfig": MessageLookupByLibrary.simpleMessage("Basic configuration"),
    "basicConfigDesc": MessageLookupByLibrary.simpleMessage(
      "Modify the basic configuration globally",
    ),
    "basicInfo": MessageLookupByLibrary.simpleMessage("Basic info"),
    "basicStrategy": MessageLookupByLibrary.simpleMessage("Basic strategies"),
    "batteryOptimizationDesc": MessageLookupByLibrary.simpleMessage(
      "To keep the app running in the background, disable battery optimization for it. Tap to open settings.",
    ),
    "bind": MessageLookupByLibrary.simpleMessage("Bind"),
    "blacklistMode": MessageLookupByLibrary.simpleMessage("Blacklist mode"),
    "blockConnection": MessageLookupByLibrary.simpleMessage("Block connection"),
    "browse": MessageLookupByLibrary.simpleMessage("Browse"),
    "bypassDomain": MessageLookupByLibrary.simpleMessage("Bypass domains"),
    "bypassDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Only takes effect while the system proxy is enabled",
    ),
    "bypassLocalWindowsOnly": MessageLookupByLibrary.simpleMessage(
      "Windows only: host names without a dot",
    ),
    "cache": MessageLookupByLibrary.simpleMessage("Cache"),
    "cacheCorrupt": MessageLookupByLibrary.simpleMessage(
      "The cache is corrupted. Clear it?",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "cancelSelectAll": MessageLookupByLibrary.simpleMessage("Deselect all"),
    "captureDns": MessageLookupByLibrary.simpleMessage("Capture system DNS"),
    "captureDnsDesc": MessageLookupByLibrary.simpleMessage(
      "Redirect all system DNS queries to the internal DNS module",
    ),
    "changeProxyFailedTip": MessageLookupByLibrary.simpleMessage(
      "Failed to switch proxy; the previous selection has been restored",
    ),
    "changelogBreaking": MessageLookupByLibrary.simpleMessage(
      "Breaking changes",
    ),
    "changelogFeatures": MessageLookupByLibrary.simpleMessage("New features"),
    "changelogFixes": MessageLookupByLibrary.simpleMessage("Bug fixes"),
    "changelogPerformance": MessageLookupByLibrary.simpleMessage("Performance"),
    "changelogReverts": MessageLookupByLibrary.simpleMessage("Reverts"),
    "checkCertificate": MessageLookupByLibrary.simpleMessage(
      "Verify TLS certificates",
    ),
    "checkCertificateDesc": MessageLookupByLibrary.simpleMessage(
      "Reject untrusted certificates. Turning this off exposes subscriptions and backups to man-in-the-middle attacks",
    ),
    "checkUpdate": MessageLookupByLibrary.simpleMessage("Check for updates"),
    "checkUpdateError": MessageLookupByLibrary.simpleMessage(
      "The app is already up to date",
    ),
    "clear": MessageLookupByLibrary.simpleMessage("Clear"),
    "clearData": MessageLookupByLibrary.simpleMessage("Clear data"),
    "clearDnsCache": MessageLookupByLibrary.simpleMessage("Clear DNS cache"),
    "clearSearch": MessageLookupByLibrary.simpleMessage("Clear search"),
    "clipboardExport": MessageLookupByLibrary.simpleMessage(
      "Export to clipboard",
    ),
    "clipboardImport": MessageLookupByLibrary.simpleMessage(
      "Import from clipboard",
    ),
    "clipboardWriteFailed": MessageLookupByLibrary.simpleMessage(
      "Could not write to the clipboard",
    ),
    "close": MessageLookupByLibrary.simpleMessage("Close"),
    "closeAll": MessageLookupByLibrary.simpleMessage("Close all"),
    "closeConnections": MessageLookupByLibrary.simpleMessage(
      "Close connections",
    ),
    "closeConnectionsPrompt": MessageLookupByLibrary.simpleMessage(
      "Close connections using the previous proxy?",
    ),
    "collapse": MessageLookupByLibrary.simpleMessage("Collapse"),
    "collapseProxyChains": MessageLookupByLibrary.simpleMessage(
      "Collapse proxy chains",
    ),
    "collapseProxyChainsDesc": MessageLookupByLibrary.simpleMessage(
      "Hide middle nodes when a proxy chain has more than three nodes",
    ),
    "collapseQuickSettingsPanel": MessageLookupByLibrary.simpleMessage(
      "Collapse Quick Settings panel",
    ),
    "collapseQuickSettingsPanelDesc": MessageLookupByLibrary.simpleMessage(
      "Collapse after tapping the tile",
    ),
    "color": MessageLookupByLibrary.simpleMessage("Color"),
    "colorSchemes": MessageLookupByLibrary.simpleMessage("Color schemes"),
    "columns": MessageLookupByLibrary.simpleMessage("Columns"),
    "compatible": MessageLookupByLibrary.simpleMessage("Compatibility mode"),
    "configDataDetected": MessageLookupByLibrary.simpleMessage(
      "Data detected in the configuration",
    ),
    "confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
    "confirmClearAllData": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to clear all data?",
    ),
    "confirmClearSelectedData": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to clear the selected data?",
    ),
    "confirmDeleteProxyGroup": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to delete this proxy group?",
    ),
    "confirmExitWindow": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to exit the current window?",
    ),
    "confirmForceCrashCore": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to force crash the core?",
    ),
    "confirmOverwriteTip": MessageLookupByLibrary.simpleMessage(
      "Confirming will overwrite existing data",
    ),
    "congestionController": MessageLookupByLibrary.simpleMessage(
      "Congestion control",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("Connected"),
    "connecting": MessageLookupByLibrary.simpleMessage("Connecting"),
    "connection": MessageLookupByLibrary.simpleMessage("Connection"),
    "connectionInfo": MessageLookupByLibrary.simpleMessage("Connection count"),
    "connections": MessageLookupByLibrary.simpleMessage("Connections"),
    "connectionsDesc": MessageLookupByLibrary.simpleMessage(
      "View current connection data",
    ),
    "connectivity": MessageLookupByLibrary.simpleMessage("Connectivity: "),
    "content": MessageLookupByLibrary.simpleMessage("Content"),
    "contentNotEmpty": MessageLookupByLibrary.simpleMessage(
      "Content cannot be empty",
    ),
    "contentScheme": MessageLookupByLibrary.simpleMessage("Content"),
    "controlGlobalAddedRules": MessageLookupByLibrary.simpleMessage(
      "Control global added rules",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Copy"),
    "copyEnvVar": MessageLookupByLibrary.simpleMessage(
      "Copy environment variables",
    ),
    "copyLink": MessageLookupByLibrary.simpleMessage("Copy link"),
    "copySuccess": MessageLookupByLibrary.simpleMessage("Copied successfully"),
    "core": MessageLookupByLibrary.simpleMessage("Core"),
    "coreBlockedByPolicyTip": m0,
    "coreBlockedBySmartAppControlTip": MessageLookupByLibrary.simpleMessage(
      "Windows Smart App Control blocked FlClashCore.exe because it is not signed. Open Windows Security → App & browser control → Smart App Control settings, choose Off, then start FlClash again. Smart App Control cannot be turned back on without reinstalling Windows.",
    ),
    "coreStatus": MessageLookupByLibrary.simpleMessage("Core status"),
    "country": MessageLookupByLibrary.simpleMessage("Region"),
    "crashTest": MessageLookupByLibrary.simpleMessage("Crash test"),
    "create": MessageLookupByLibrary.simpleMessage("Create"),
    "createProfile": MessageLookupByLibrary.simpleMessage("Create profile"),
    "createProfileFromUrlTip": m1,
    "creationTime": MessageLookupByLibrary.simpleMessage("Creation time"),
    "custom": MessageLookupByLibrary.simpleMessage("Custom"),
    "cut": MessageLookupByLibrary.simpleMessage("Cut"),
    "dark": MessageLookupByLibrary.simpleMessage("Dark"),
    "dashboard": MessageLookupByLibrary.simpleMessage("Dashboard"),
    "dataChangedSave": MessageLookupByLibrary.simpleMessage(
      "Data changes detected. Save them?",
    ),
    "databaseWriteFailedTip": MessageLookupByLibrary.simpleMessage(
      "Failed to save the change; it has been rolled back",
    ),
    "davDirectory": MessageLookupByLibrary.simpleMessage("Directory"),
    "daysAgo": m2,
    "defaultNameserver": MessageLookupByLibrary.simpleMessage(
      "Default nameserver",
    ),
    "defaultNameserverDesc": MessageLookupByLibrary.simpleMessage(
      "Used to resolve DNS servers",
    ),
    "defaultText": MessageLookupByLibrary.simpleMessage("Default"),
    "delay": MessageLookupByLibrary.simpleMessage("Delay"),
    "delayTest": MessageLookupByLibrary.simpleMessage("Delay test"),
    "delete": MessageLookupByLibrary.simpleMessage("Delete"),
    "deleteMultipTip": m3,
    "deleteTip": m4,
    "desc": MessageLookupByLibrary.simpleMessage(
      "A multi-platform proxy client based on mihomo, simple and easy to use, open-source and ad-free.",
    ),
    "descending": MessageLookupByLibrary.simpleMessage("Descending"),
    "destination": MessageLookupByLibrary.simpleMessage("Destination"),
    "destinationGeoIP": MessageLookupByLibrary.simpleMessage(
      "Destination GeoIP",
    ),
    "destinationIPASN": MessageLookupByLibrary.simpleMessage(
      "Destination IP ASN",
    ),
    "details": m5,
    "detectionTip": MessageLookupByLibrary.simpleMessage(
      "Relies on a third-party API; for reference only",
    ),
    "developerMode": MessageLookupByLibrary.simpleMessage("Developer mode"),
    "developerModeEnableTip": MessageLookupByLibrary.simpleMessage(
      "Developer mode is enabled.",
    ),
    "dialerProxy": MessageLookupByLibrary.simpleMessage("Dialer proxy"),
    "dialerProxyDesc": MessageLookupByLibrary.simpleMessage(
      "The outbound used to reach the NTP server",
    ),
    "direct": MessageLookupByLibrary.simpleMessage("Direct"),
    "disableUDP": MessageLookupByLibrary.simpleMessage("Disable UDP"),
    "disabledText": MessageLookupByLibrary.simpleMessage("Disabled"),
    "disclaimer": MessageLookupByLibrary.simpleMessage("Disclaimer"),
    "disclaimerDesc": MessageLookupByLibrary.simpleMessage(
      "This software is intended only for non-commercial uses such as learning and research. Using it for any commercial purpose is strictly prohibited; any commercial activity is unrelated to this software.",
    ),
    "disconnected": MessageLookupByLibrary.simpleMessage("Disconnected"),
    "discoverNewVersion": MessageLookupByLibrary.simpleMessage(
      "New version found",
    ),
    "dnsCacheCleared": MessageLookupByLibrary.simpleMessage(
      "DNS cache cleared",
    ),
    "dnsDesc": MessageLookupByLibrary.simpleMessage(
      "Update DNS-related settings",
    ),
    "dnsHijack": MessageLookupByLibrary.simpleMessage("DNS hijack"),
    "dnsHijackDesc": MessageLookupByLibrary.simpleMessage(
      "Redirect DNS queries to the internal DNS module",
    ),
    "dnsHijacking": MessageLookupByLibrary.simpleMessage("DNS hijacking"),
    "dnsIPv6Desc": MessageLookupByLibrary.simpleMessage(
      "When disabled, AAAA queries return an empty result",
    ),
    "dnsMode": MessageLookupByLibrary.simpleMessage("DNS mode"),
    "dnsQueries": MessageLookupByLibrary.simpleMessage("DNS queries"),
    "dnsQueriesDesc": MessageLookupByLibrary.simpleMessage(
      "Core DNS resolution records",
    ),
    "domain": MessageLookupByLibrary.simpleMessage("Domain"),
    "download": MessageLookupByLibrary.simpleMessage("Download"),
    "downloadSpeed": MessageLookupByLibrary.simpleMessage("Download speed"),
    "downloadTraffic": MessageLookupByLibrary.simpleMessage("Download traffic"),
    "easyTierConnectionLatency": MessageLookupByLibrary.simpleMessage(
      "Connection latency",
    ),
    "easyTierDnsZone": MessageLookupByLibrary.simpleMessage("DNS zone"),
    "easyTierFeatureFlags": MessageLookupByLibrary.simpleMessage(
      "Feature flags",
    ),
    "easyTierInstanceId": MessageLookupByLibrary.simpleMessage("Instance ID"),
    "easyTierLatencyFirstPathLatency": MessageLookupByLibrary.simpleMessage(
      "Path latency (latency first)",
    ),
    "easyTierListeners": MessageLookupByLibrary.simpleMessage("Listeners"),
    "easyTierLocalEndpoint": MessageLookupByLibrary.simpleMessage(
      "Local endpoint",
    ),
    "easyTierLossRate": MessageLookupByLibrary.simpleMessage("Packet loss"),
    "easyTierMinDirectLatency": MessageLookupByLibrary.simpleMessage(
      "Minimum direct latency",
    ),
    "easyTierNextHop": MessageLookupByLibrary.simpleMessage("Next-hop peer ID"),
    "easyTierPathLatency": MessageLookupByLibrary.simpleMessage(
      "Path latency (hop-count first)",
    ),
    "easyTierPeerId": MessageLookupByLibrary.simpleMessage("Peer ID"),
    "easyTierProtocol": MessageLookupByLibrary.simpleMessage(
      "Transport protocol",
    ),
    "easyTierPublicServer": MessageLookupByLibrary.simpleMessage(
      "Public server",
    ),
    "easyTierRemoteEndpoint": MessageLookupByLibrary.simpleMessage(
      "Remote endpoint",
    ),
    "easyTierRouteCost": MessageLookupByLibrary.simpleMessage("Route cost"),
    "easyTierRxPackets": MessageLookupByLibrary.simpleMessage(
      "Received packets",
    ),
    "easyTierTxPackets": MessageLookupByLibrary.simpleMessage("Sent packets"),
    "edit": MessageLookupByLibrary.simpleMessage("Edit"),
    "editGlobalRules": MessageLookupByLibrary.simpleMessage(
      "Edit global rules",
    ),
    "editProxy": MessageLookupByLibrary.simpleMessage("Edit proxy"),
    "editProxyGroup": MessageLookupByLibrary.simpleMessage("Edit proxy group"),
    "editRule": MessageLookupByLibrary.simpleMessage("Edit rule"),
    "editSsid": MessageLookupByLibrary.simpleMessage("Edit SSID"),
    "editorUnavailable": MessageLookupByLibrary.simpleMessage(
      "Editor unavailable",
    ),
    "emptyTip": m6,
    "en": MessageLookupByLibrary.simpleMessage("English"),
    "enableExternalController": MessageLookupByLibrary.simpleMessage(
      "Enable external controller",
    ),
    "enabledText": MessageLookupByLibrary.simpleMessage("Enabled"),
    "endpointIndependentNat": MessageLookupByLibrary.simpleMessage(
      "NAT enhancement",
    ),
    "endpointIndependentNatDesc": MessageLookupByLibrary.simpleMessage(
      "Optimize UDP and P2P application connectivity",
    ),
    "endpoints": MessageLookupByLibrary.simpleMessage("Endpoints"),
    "enforceRoutes": MessageLookupByLibrary.simpleMessage("Enforce routes"),
    "enforceRoutesDesc": MessageLookupByLibrary.simpleMessage(
      "Ensure traffic is routed through the tunnel even when more specific routes exist",
    ),
    "entries": MessageLookupByLibrary.simpleMessage(" entries"),
    "entriesCount": m7,
    "error": MessageLookupByLibrary.simpleMessage("Error"),
    "exclude": MessageLookupByLibrary.simpleMessage("Hide from recent tasks"),
    "excludeAPNs": MessageLookupByLibrary.simpleMessage("Exclude APNs"),
    "excludeAPNsDesc": MessageLookupByLibrary.simpleMessage(
      "Allow Apple Push Notification traffic to bypass the tunnel",
    ),
    "excludeCellularServices": MessageLookupByLibrary.simpleMessage(
      "Exclude cellular services",
    ),
    "excludeCellularServicesDesc": MessageLookupByLibrary.simpleMessage(
      "Allow cellular service traffic such as Wi-Fi Calling to bypass the tunnel",
    ),
    "excludeDesc": MessageLookupByLibrary.simpleMessage(
      "Hide the app from recent tasks while it is in the background",
    ),
    "excludeDeviceCommunication": MessageLookupByLibrary.simpleMessage(
      "Exclude device communication",
    ),
    "excludeDeviceCommunicationDesc": MessageLookupByLibrary.simpleMessage(
      "Allow device-to-device traffic such as AirDrop and AirPlay to bypass the tunnel",
    ),
    "excludeLocalNetworks": MessageLookupByLibrary.simpleMessage(
      "Exclude local networks",
    ),
    "excludeLocalNetworksDesc": MessageLookupByLibrary.simpleMessage(
      "Allow direct access to devices on the local network",
    ),
    "excludeProxyFilter": MessageLookupByLibrary.simpleMessage(
      "Exclude proxy filter",
    ),
    "excludeSsids": MessageLookupByLibrary.simpleMessage("Exclude SSIDs"),
    "excludeSsidsDesc": MessageLookupByLibrary.simpleMessage(
      "When connected to Wi-Fi with an excluded SSID, the app\'s running state switches automatically",
    ),
    "excludeType": MessageLookupByLibrary.simpleMessage("Exclude type"),
    "existsTip": m8,
    "exit": MessageLookupByLibrary.simpleMessage("Exit"),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage("Exit full screen"),
    "expand": MessageLookupByLibrary.simpleMessage("Expand"),
    "expectedStatus": MessageLookupByLibrary.simpleMessage("Expected status"),
    "expireTime": MessageLookupByLibrary.simpleMessage("Expiration time"),
    "exportFile": MessageLookupByLibrary.simpleMessage("Export file"),
    "exportLogs": MessageLookupByLibrary.simpleMessage("Export logs"),
    "exportSuccess": MessageLookupByLibrary.simpleMessage("Export successful"),
    "expressiveScheme": MessageLookupByLibrary.simpleMessage("Expressive"),
    "externalController": MessageLookupByLibrary.simpleMessage(
      "External controller",
    ),
    "externalControllerDesc": MessageLookupByLibrary.simpleMessage(
      "Configure external access to the Mihomo core",
    ),
    "externalFetch": MessageLookupByLibrary.simpleMessage("External fetch"),
    "externalLink": MessageLookupByLibrary.simpleMessage("External link"),
    "extraLarge": MessageLookupByLibrary.simpleMessage("Extra large"),
    "fakeipFilter": MessageLookupByLibrary.simpleMessage("Fake-IP filter"),
    "fakeipFilterDesc": MessageLookupByLibrary.simpleMessage(
      "Domains matched in Fake IP mode receive real IP addresses instead of Fake IP addresses",
    ),
    "fakeipRange": MessageLookupByLibrary.simpleMessage("Fake-IP range"),
    "fallback": MessageLookupByLibrary.simpleMessage("Fallback"),
    "fallbackDesc": MessageLookupByLibrary.simpleMessage(
      "Usually an overseas DNS",
    ),
    "fallbackDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Matching domains use fallback directly without querying nameserver",
    ),
    "fallbackFilter": MessageLookupByLibrary.simpleMessage("Fallback filter"),
    "fallbackGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "Checks nameserver results against GeoIP code; results outside that region use fallback",
    ),
    "fallbackGeositeDesc": MessageLookupByLibrary.simpleMessage(
      "Domains matching these GeoSite categories use fallback directly",
    ),
    "fallbackIpcidrDesc": MessageLookupByLibrary.simpleMessage(
      "Nameserver results matching these CIDR prefixes are replaced with fallback results",
    ),
    "features": MessageLookupByLibrary.simpleMessage("Features"),
    "fidelityScheme": MessageLookupByLibrary.simpleMessage("Fidelity"),
    "file": MessageLookupByLibrary.simpleMessage("File"),
    "fileDesc": MessageLookupByLibrary.simpleMessage(
      "Upload a profile file directly",
    ),
    "fileIsUpdate": MessageLookupByLibrary.simpleMessage(
      "The file has been modified. Save the changes?",
    ),
    "fileName": MessageLookupByLibrary.simpleMessage("File name"),
    "filter": MessageLookupByLibrary.simpleMessage("Filter"),
    "findProcessMode": MessageLookupByLibrary.simpleMessage("Find process"),
    "findProcessModeDesc": MessageLookupByLibrary.simpleMessage(
      "Enabling causes some performance loss",
    ),
    "followGlobal": MessageLookupByLibrary.simpleMessage("Follow global"),
    "followProfile": MessageLookupByLibrary.simpleMessage("Follow profile"),
    "fontFamily": MessageLookupByLibrary.simpleMessage("Font family"),
    "fontSize": MessageLookupByLibrary.simpleMessage("Size"),
    "forceDnsMapping": MessageLookupByLibrary.simpleMessage(
      "Force DNS mapping",
    ),
    "forceDnsMappingDesc": MessageLookupByLibrary.simpleMessage(
      "Also sniff connections whose domain came from DNS mapping",
    ),
    "forceDomain": MessageLookupByLibrary.simpleMessage("Force sniff domains"),
    "forceDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Always sniff these domains",
    ),
    "forceRestartCoreTip": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to force restart the core?",
    ),
    "forwardMulticast": MessageLookupByLibrary.simpleMessage(
      "Forward UDP multicast",
    ),
    "forwardMulticastDesc": MessageLookupByLibrary.simpleMessage(
      "Forward UDP multicast packets through TUN",
    ),
    "fruitSaladScheme": MessageLookupByLibrary.simpleMessage("Fruit salad"),
    "general": MessageLookupByLibrary.simpleMessage("General"),
    "generalDesc": MessageLookupByLibrary.simpleMessage(
      "General settings for the app and core",
    ),
    "generateFromPrivateKey": MessageLookupByLibrary.simpleMessage(
      "Generate from Age private key",
    ),
    "generateSecret": MessageLookupByLibrary.simpleMessage("Generate"),
    "geoAutoUpdate": MessageLookupByLibrary.simpleMessage("Auto update"),
    "geoAutoUpdateInterval": MessageLookupByLibrary.simpleMessage(
      "Auto-update interval",
    ),
    "geoAutoUpdateIntervalTip": MessageLookupByLibrary.simpleMessage(
      "The auto-update interval must be greater than 0",
    ),
    "geoOptions": MessageLookupByLibrary.simpleMessage("Geo options"),
    "geoResources": MessageLookupByLibrary.simpleMessage("Geo resources"),
    "geoSkipped": m9,
    "geoUpdated": m10,
    "geoUpdating": m11,
    "geodataLoader": MessageLookupByLibrary.simpleMessage(
      "Geo low-memory mode",
    ),
    "geodataLoaderDesc": MessageLookupByLibrary.simpleMessage(
      "Use the low-memory Geo loader",
    ),
    "geoipCode": MessageLookupByLibrary.simpleMessage("GeoIP code"),
    "geositeMatcher": MessageLookupByLibrary.simpleMessage(
      "High performance Geo matcher",
    ),
    "geositeMatcherDesc": MessageLookupByLibrary.simpleMessage(
      "Enabling will use the minimal perfect hash algorithm for matching",
    ),
    "global": MessageLookupByLibrary.simpleMessage("Global"),
    "go": MessageLookupByLibrary.simpleMessage("Go"),
    "goDownload": MessageLookupByLibrary.simpleMessage("Download"),
    "goToConfigureScript": MessageLookupByLibrary.simpleMessage(
      "Go to script configuration",
    ),
    "goroutineInfo": MessageLookupByLibrary.simpleMessage("Goroutines"),
    "hasCacheChange": MessageLookupByLibrary.simpleMessage(
      "Cache the changes?",
    ),
    "header": MessageLookupByLibrary.simpleMessage("Header"),
    "helperCorruptTip": MessageLookupByLibrary.simpleMessage(
      "Helper service unavailable; TUN mode cannot be enabled. Reinstall FlClash to restore it.",
    ),
    "hide": MessageLookupByLibrary.simpleMessage("Hide"),
    "hideFromList": MessageLookupByLibrary.simpleMessage("Hide from list"),
    "hidePassword": MessageLookupByLibrary.simpleMessage("Hide password"),
    "hideUnavailable": MessageLookupByLibrary.simpleMessage("Hide timeout"),
    "highPriorityAutoLaunch": MessageLookupByLibrary.simpleMessage(
      "High priority auto launch",
    ),
    "highPriorityAutoLaunchDesc": MessageLookupByLibrary.simpleMessage(
      "Use a Windows scheduled task to start earlier",
    ),
    "host": MessageLookupByLibrary.simpleMessage("Host"),
    "hostsDesc": MessageLookupByLibrary.simpleMessage("Append hosts"),
    "hotkeyConflict": MessageLookupByLibrary.simpleMessage("Hotkey conflict"),
    "hotkeyConflictWith": m12,
    "hotkeyDesc": MessageLookupByLibrary.simpleMessage(
      "Global hotkeys work even while the window is hidden. Tap an action to record its key combination.",
    ),
    "hotkeyManagement": MessageLookupByLibrary.simpleMessage(
      "Hotkey management",
    ),
    "hotkeyManagementDesc": MessageLookupByLibrary.simpleMessage(
      "Control the app with the keyboard",
    ),
    "hotkeyNeedsModifier": m13,
    "hotkeyNotSet": MessageLookupByLibrary.simpleMessage("Not set"),
    "hotkeyUnavailable": MessageLookupByLibrary.simpleMessage(
      "Not registered, it may be taken by another app",
    ),
    "hours": MessageLookupByLibrary.simpleMessage("hours"),
    "hoursAgo": m14,
    "hoursCount": m15,
    "icmpForwarding": MessageLookupByLibrary.simpleMessage("ICMP forwarding"),
    "icmpForwardingDesc": MessageLookupByLibrary.simpleMessage(
      "Enable ICMP ping",
    ),
    "icon": MessageLookupByLibrary.simpleMessage("Icon"),
    "iconRecords": MessageLookupByLibrary.simpleMessage("Icon records"),
    "iconSource": MessageLookupByLibrary.simpleMessage("Icon source"),
    "iconStyle": MessageLookupByLibrary.simpleMessage("Icon style"),
    "iconUrl": MessageLookupByLibrary.simpleMessage("Icon URL"),
    "ignoreBatteryOptimization": MessageLookupByLibrary.simpleMessage(
      "Ignore battery optimization",
    ),
    "ignoreCertificateErrors": MessageLookupByLibrary.simpleMessage(
      "Ignore certificate validation",
    ),
    "ignoreCertificateErrorsDesc": MessageLookupByLibrary.simpleMessage(
      "Allow HTTPS connections with invalid certificates. This reduces security",
    ),
    "import": MessageLookupByLibrary.simpleMessage("Import"),
    "importFile": MessageLookupByLibrary.simpleMessage("Import from file"),
    "importFromURL": MessageLookupByLibrary.simpleMessage("Import from URL"),
    "importUrl": MessageLookupByLibrary.simpleMessage("Import from URL"),
    "inbound": MessageLookupByLibrary.simpleMessage("Inbound"),
    "includeAllNetworks": MessageLookupByLibrary.simpleMessage(
      "Include all networks",
    ),
    "includeAllNetworksDesc": MessageLookupByLibrary.simpleMessage(
      "Route all network traffic through the tunnel, including local and cellular services",
    ),
    "includeAllProxies": MessageLookupByLibrary.simpleMessage(
      "Include all proxies",
    ),
    "includeAllProxiesTip": MessageLookupByLibrary.simpleMessage(
      "Imports all proxies outside proxy groups; extra proxy groups can be added below",
    ),
    "includeAllProxyProviders": MessageLookupByLibrary.simpleMessage(
      "Include all proxy providers",
    ),
    "includeAllProxyProvidersTip": MessageLookupByLibrary.simpleMessage(
      "When enabled, the imported proxy providers are overridden",
    ),
    "infiniteTime": MessageLookupByLibrary.simpleMessage("Never expires"),
    "init": MessageLookupByLibrary.simpleMessage("Init"),
    "initialize": MessageLookupByLibrary.simpleMessage("Initialize"),
    "initiator": MessageLookupByLibrary.simpleMessage("Initiator"),
    "inputCorrectHotkey": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid hotkey",
    ),
    "inputProxyGroupName": MessageLookupByLibrary.simpleMessage(
      "Enter the proxy group name",
    ),
    "inputRuleContent": MessageLookupByLibrary.simpleMessage(
      "Enter the rule content",
    ),
    "installedAppsPermissionDeniedMessage": MessageLookupByLibrary.simpleMessage(
      "The app list permission was denied, so installed apps cannot be listed. Please grant it manually in system settings.",
    ),
    "installedAppsPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "This system hides the installed app list until the permission is granted. Authorize it to configure the per-app proxy.",
    ),
    "installedAppsPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "App list permission required",
    ),
    "intelligentSelected": MessageLookupByLibrary.simpleMessage(
      "Smart selection",
    ),
    "interfaceName": MessageLookupByLibrary.simpleMessage("Interface name"),
    "interfaceNameDesc": MessageLookupByLibrary.simpleMessage(
      "Network interface used for outbound connections",
    ),
    "interfaceNameMode": MessageLookupByLibrary.simpleMessage(
      "Outbound interface",
    ),
    "internet": MessageLookupByLibrary.simpleMessage("Internet"),
    "interval": MessageLookupByLibrary.simpleMessage("Interval"),
    "intranetIP": MessageLookupByLibrary.simpleMessage("Intranet IP"),
    "invalidBackupFile": MessageLookupByLibrary.simpleMessage(
      "Invalid backup file",
    ),
    "invalidBackupFileName": MessageLookupByLibrary.simpleMessage(
      "Enter a valid file name without path separators or special characters, within 255 bytes.",
    ),
    "invalidDavDirectory": MessageLookupByLibrary.simpleMessage(
      "Enter a valid directory without . or .. segments, backslashes, or special characters.",
    ),
    "invalidPolicy": m16,
    "invalidProxy": m17,
    "invalidProxyProvider": m18,
    "invalidSubRule": m19,
    "ipcidr": MessageLookupByLibrary.simpleMessage("IP CIDR"),
    "ipv6Desc": MessageLookupByLibrary.simpleMessage(
      "When enabled, IPv6 traffic can be received",
    ),
    "ipv6InboundDesc": MessageLookupByLibrary.simpleMessage(
      "Allow IPv6 inbound",
    ),
    "ja": MessageLookupByLibrary.simpleMessage("Japanese"),
    "justNow": MessageLookupByLibrary.simpleMessage("Just now"),
    "keepAliveIntervalDesc": MessageLookupByLibrary.simpleMessage(
      "TCP keep-alive interval",
    ),
    "key": MessageLookupByLibrary.simpleMessage("Key"),
    "language": MessageLookupByLibrary.simpleMessage("Language"),
    "large": MessageLookupByLibrary.simpleMessage("Large"),
    "layout": MessageLookupByLibrary.simpleMessage("Layout"),
    "level": MessageLookupByLibrary.simpleMessage("Level"),
    "light": MessageLookupByLibrary.simpleMessage("Light"),
    "lineHeight": MessageLookupByLibrary.simpleMessage("Line spacing"),
    "lineWrap": MessageLookupByLibrary.simpleMessage("Word wrap"),
    "list": MessageLookupByLibrary.simpleMessage("List"),
    "listen": MessageLookupByLibrary.simpleMessage("Listen"),
    "listeningPort": MessageLookupByLibrary.simpleMessage("Listening port"),
    "loading": MessageLookupByLibrary.simpleMessage("Loading..."),
    "local": MessageLookupByLibrary.simpleMessage("Local"),
    "localBackupDesc": MessageLookupByLibrary.simpleMessage(
      "Back up data locally",
    ),
    "locationPermission": MessageLookupByLibrary.simpleMessage(
      "Location permission",
    ),
    "locationPermissionDeniedMessage": MessageLookupByLibrary.simpleMessage(
      "Location permission was denied, so the current Wi-Fi name cannot be read. Please enable location permission manually in system settings.",
    ),
    "locationPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "The system requires location permission to read the Wi-Fi name. On Android choose \"Allow all the time\", otherwise the Wi-Fi name cannot be read while the app is in the background.",
    ),
    "locationPermissionGuide": m20,
    "locationPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "Location permission required",
    ),
    "log": MessageLookupByLibrary.simpleMessage("Log"),
    "logLevel": MessageLookupByLibrary.simpleMessage("Log level"),
    "logcat": MessageLookupByLibrary.simpleMessage("Logcat"),
    "logcatDesc": MessageLookupByLibrary.simpleMessage(
      "Disabling hides the log entry point",
    ),
    "logs": MessageLookupByLibrary.simpleMessage("Logs"),
    "logsDesc": MessageLookupByLibrary.simpleMessage("Captured log records"),
    "logsTest": MessageLookupByLibrary.simpleMessage("Logs test"),
    "loopback": MessageLookupByLibrary.simpleMessage("Loopback unlock tool"),
    "loopbackDesc": MessageLookupByLibrary.simpleMessage(
      "Used for UWP loopback exemption",
    ),
    "loose": MessageLookupByLibrary.simpleMessage("Loose"),
    "manual": MessageLookupByLibrary.simpleMessage("Manual"),
    "matchSourceIp": MessageLookupByLibrary.simpleMessage("Match source IP"),
    "matchTarget": MessageLookupByLibrary.simpleMessage("MATCH-TARGET"),
    "matchTargetDesc": MessageLookupByLibrary.simpleMessage(
      "Where rules targeting MATCH-TARGET go. Defaults to the target of the final MATCH rule in this profile.",
    ),
    "matchTargetTitle": MessageLookupByLibrary.simpleMessage("Match target"),
    "maxFailedTimes": MessageLookupByLibrary.simpleMessage("Max failures"),
    "maxLengthTip": m21,
    "maximize": MessageLookupByLibrary.simpleMessage("Maximize"),
    "memoryApp": MessageLookupByLibrary.simpleMessage("App memory"),
    "memoryCleanup": MessageLookupByLibrary.simpleMessage("Clean up"),
    "memoryFootprint": MessageLookupByLibrary.simpleMessage("Memory footprint"),
    "memoryGC": MessageLookupByLibrary.simpleMessage("GC metadata"),
    "memoryHeapIdle": MessageLookupByLibrary.simpleMessage(
      "Retained idle heap",
    ),
    "memoryHeapObjects": MessageLookupByLibrary.simpleMessage("Heap objects"),
    "memoryHeapReleased": MessageLookupByLibrary.simpleMessage(
      "Returned to OS",
    ),
    "memoryHeapUnused": MessageLookupByLibrary.simpleMessage(
      "Unused heap spans",
    ),
    "memoryInfo": MessageLookupByLibrary.simpleMessage("Memory info"),
    "memoryMetadata": MessageLookupByLibrary.simpleMessage("Runtime metadata"),
    "memoryOther": MessageLookupByLibrary.simpleMessage("Other runtime memory"),
    "memoryReadFailed": MessageLookupByLibrary.simpleMessage(
      "Unable to read memory. Retrying…",
    ),
    "memoryStacks": MessageLookupByLibrary.simpleMessage("Stacks"),
    "memoryTotal": MessageLookupByLibrary.simpleMessage("Go memory usage"),
    "messageTest": MessageLookupByLibrary.simpleMessage("Message test"),
    "messageTestTip": MessageLookupByLibrary.simpleMessage(
      "This is a message.",
    ),
    "min": MessageLookupByLibrary.simpleMessage("Minimal"),
    "minimize": MessageLookupByLibrary.simpleMessage("Minimize"),
    "minimizeOnExit": MessageLookupByLibrary.simpleMessage("Minimize on exit"),
    "minimizeOnExitDesc": MessageLookupByLibrary.simpleMessage(
      "Override the default system exit behavior",
    ),
    "minutesAgo": m22,
    "mixedPort": MessageLookupByLibrary.simpleMessage("Mixed port"),
    "mode": MessageLookupByLibrary.simpleMessage("Mode"),
    "monochromeScheme": MessageLookupByLibrary.simpleMessage("Monochrome"),
    "monochromeTrayIcon": MessageLookupByLibrary.simpleMessage(
      "Monochrome tray icon",
    ),
    "monthsAgo": m23,
    "more": MessageLookupByLibrary.simpleMessage("More"),
    "mtu": MessageLookupByLibrary.simpleMessage("MTU"),
    "mtuRangeTip": MessageLookupByLibrary.simpleMessage(
      "MTU must be an integer between 1 and 65535",
    ),
    "multipleValuesTip": MessageLookupByLibrary.simpleMessage(
      "Separate multiple values with commas",
    ),
    "name": MessageLookupByLibrary.simpleMessage("Name"),
    "nameserver": MessageLookupByLibrary.simpleMessage("Nameserver"),
    "nameserverDesc": MessageLookupByLibrary.simpleMessage(
      "Used to resolve domains",
    ),
    "nameserverPolicy": MessageLookupByLibrary.simpleMessage(
      "Nameserver policy",
    ),
    "nameserverPolicyDesc": MessageLookupByLibrary.simpleMessage(
      "Assigns specific DNS servers to matching domains, geosite categories, or rule sets",
    ),
    "needsLogin": MessageLookupByLibrary.simpleMessage("Sign-in required"),
    "network": MessageLookupByLibrary.simpleMessage("Network"),
    "networkDesc": MessageLookupByLibrary.simpleMessage(
      "Adjust network-related settings",
    ),
    "networkDetection": MessageLookupByLibrary.simpleMessage(
      "Network detection",
    ),
    "networkException": MessageLookupByLibrary.simpleMessage(
      "Network error, please check your connection and try again",
    ),
    "networkExtension": MessageLookupByLibrary.simpleMessage(
      "Network extension",
    ),
    "networkId": MessageLookupByLibrary.simpleMessage("Network ID"),
    "networkNotFound": MessageLookupByLibrary.simpleMessage(
      "Network not found",
    ),
    "networkSpeed": MessageLookupByLibrary.simpleMessage("Network speed"),
    "networkSpeedNotification": MessageLookupByLibrary.simpleMessage(
      "Show real-time network speed",
    ),
    "networkSpeedNotificationDesc": MessageLookupByLibrary.simpleMessage(
      "Show real-time network speed in the system status area; may slightly increase power usage",
    ),
    "networkType": MessageLookupByLibrary.simpleMessage("Network type"),
    "networking": MessageLookupByLibrary.simpleMessage("Networking"),
    "networkingDesc": MessageLookupByLibrary.simpleMessage(
      "View status of P2P networks",
    ),
    "networkingError": MessageLookupByLibrary.simpleMessage("Error"),
    "networkingNoOutbounds": MessageLookupByLibrary.simpleMessage(
      "No P2P outbound in the current configuration",
    ),
    "neutralScheme": MessageLookupByLibrary.simpleMessage("Neutral"),
    "newProfile": MessageLookupByLibrary.simpleMessage("New"),
    "newProfileDesc": MessageLookupByLibrary.simpleMessage(
      "Write a profile manually",
    ),
    "nextMatch": MessageLookupByLibrary.simpleMessage("Next match"),
    "no": MessageLookupByLibrary.simpleMessage("No"),
    "noData": MessageLookupByLibrary.simpleMessage("No data"),
    "noDirectories": MessageLookupByLibrary.simpleMessage("No subdirectories"),
    "noFilterCondition": MessageLookupByLibrary.simpleMessage(
      "No filter conditions",
    ),
    "noHotKey": MessageLookupByLibrary.simpleMessage("No hotkeys yet"),
    "noInfo": MessageLookupByLibrary.simpleMessage("No info"),
    "noLongerRemind": MessageLookupByLibrary.simpleMessage(
      "Don\'t remind me again",
    ),
    "noNetwork": MessageLookupByLibrary.simpleMessage("No network"),
    "noNetworkApp": MessageLookupByLibrary.simpleMessage("No-network apps"),
    "noRecords": MessageLookupByLibrary.simpleMessage("No records"),
    "noRemoteBackups": MessageLookupByLibrary.simpleMessage(
      "No remote backups found",
    ),
    "noResolve": MessageLookupByLibrary.simpleMessage("Don\'t resolve IP"),
    "noResolveHostname": MessageLookupByLibrary.simpleMessage(
      "Don\'t resolve hostname",
    ),
    "nodeTrafficReadFailed": MessageLookupByLibrary.simpleMessage(
      "Unable to read traffic. Retrying…",
    ),
    "nodeTrafficUsage": MessageLookupByLibrary.simpleMessage("Node traffic"),
    "nodes": MessageLookupByLibrary.simpleMessage("Nodes"),
    "none": MessageLookupByLibrary.simpleMessage("None"),
    "notSelectedTip": MessageLookupByLibrary.simpleMessage(
      "The current proxy group cannot be selected",
    ),
    "ntpDesc": MessageLookupByLibrary.simpleMessage(
      "Update NTP-related settings",
    ),
    "ntpInterval": MessageLookupByLibrary.simpleMessage(
      "Sync interval (minutes)",
    ),
    "ntpStatusDesc": MessageLookupByLibrary.simpleMessage(
      "Take the time from an NTP server instead of the system clock",
    ),
    "nullProfileDesc": MessageLookupByLibrary.simpleMessage(
      "No profiles yet, please add one first",
    ),
    "nullTip": m24,
    "numberTip": m25,
    "offline": MessageLookupByLibrary.simpleMessage("Offline"),
    "onDemand": MessageLookupByLibrary.simpleMessage("On demand"),
    "onDemandDesc": MessageLookupByLibrary.simpleMessage(
      "Configure the app\'s running state for specific scenarios",
    ),
    "online": MessageLookupByLibrary.simpleMessage("Online"),
    "onlyConfig": MessageLookupByLibrary.simpleMessage("Config only"),
    "onlyEmoji": MessageLookupByLibrary.simpleMessage("Emoji only"),
    "onlyIcon": MessageLookupByLibrary.simpleMessage("Icon only"),
    "onlyStatisticsProxy": MessageLookupByLibrary.simpleMessage(
      "Only count proxy traffic",
    ),
    "onlyStatisticsProxyDesc": MessageLookupByLibrary.simpleMessage(
      "When enabled, only proxy traffic is counted",
    ),
    "openInGitHub": MessageLookupByLibrary.simpleMessage("Open in GitHub"),
    "optional": MessageLookupByLibrary.simpleMessage("Optional"),
    "options": MessageLookupByLibrary.simpleMessage("Options"),
    "other": MessageLookupByLibrary.simpleMessage("Other"),
    "outboundMode": MessageLookupByLibrary.simpleMessage("Outbound mode"),
    "override": MessageLookupByLibrary.simpleMessage("Override"),
    "overrideDestination": MessageLookupByLibrary.simpleMessage(
      "Override destination",
    ),
    "overrideDestinationDesc": MessageLookupByLibrary.simpleMessage(
      "Connect to the sniffed domain instead of the original address",
    ),
    "overrideDns": MessageLookupByLibrary.simpleMessage("Override DNS"),
    "overrideDnsDesc": MessageLookupByLibrary.simpleMessage(
      "When enabled, the DNS options in the profile are overridden",
    ),
    "overrideMode": MessageLookupByLibrary.simpleMessage("Override mode"),
    "overrideNtp": MessageLookupByLibrary.simpleMessage("Override NTP"),
    "overrideNtpDesc": MessageLookupByLibrary.simpleMessage(
      "When enabled, the NTP options in the profile are overridden",
    ),
    "overrideScript": MessageLookupByLibrary.simpleMessage("Override script"),
    "overrideSniffer": MessageLookupByLibrary.simpleMessage("Override sniffer"),
    "overrideSnifferDesc": MessageLookupByLibrary.simpleMessage(
      "When enabled, the sniffer options in the profile are overridden",
    ),
    "overwriteTypeCustom": MessageLookupByLibrary.simpleMessage("Custom"),
    "overwriteTypeCustomDesc": MessageLookupByLibrary.simpleMessage(
      "Custom mode: fully customize proxy groups and rules",
    ),
    "palette": MessageLookupByLibrary.simpleMessage("Palette"),
    "parentDirectory": MessageLookupByLibrary.simpleMessage("Parent directory"),
    "parsePureIp": MessageLookupByLibrary.simpleMessage("Parse pure IP"),
    "parsePureIpDesc": MessageLookupByLibrary.simpleMessage(
      "Sniff connections made to a bare IP address",
    ),
    "password": MessageLookupByLibrary.simpleMessage("Password"),
    "paste": MessageLookupByLibrary.simpleMessage("Paste"),
    "pickFromAlbum": MessageLookupByLibrary.simpleMessage("Choose from album"),
    "pinWindow": MessageLookupByLibrary.simpleMessage("Pin window"),
    "pleaseBindWebDAV": MessageLookupByLibrary.simpleMessage(
      "Please bind WebDAV",
    ),
    "pleaseEnterScriptName": MessageLookupByLibrary.simpleMessage(
      "Please enter a script name",
    ),
    "pleaseUploadValidQrcode": MessageLookupByLibrary.simpleMessage(
      "Please upload a valid QR code",
    ),
    "port": MessageLookupByLibrary.simpleMessage("Port"),
    "portConflictTip": MessageLookupByLibrary.simpleMessage(
      "Please enter a different port",
    ),
    "portTip": m26,
    "positiveIntegerTip": MessageLookupByLibrary.simpleMessage(
      "Please enter an integer greater than 0",
    ),
    "predictiveBack": MessageLookupByLibrary.simpleMessage("Predictive back"),
    "preferH3": MessageLookupByLibrary.simpleMessage("Prefer HTTP/3"),
    "preferH3Desc": MessageLookupByLibrary.simpleMessage(
      "Prefer HTTP/3 for DoH",
    ),
    "prerequisites": MessageLookupByLibrary.simpleMessage("Prerequisites"),
    "pressKeyboard": MessageLookupByLibrary.simpleMessage("Please press a key"),
    "preview": MessageLookupByLibrary.simpleMessage("Preview"),
    "previousMatch": MessageLookupByLibrary.simpleMessage("Previous match"),
    "process": MessageLookupByLibrary.simpleMessage("Process"),
    "profile": MessageLookupByLibrary.simpleMessage("Profile"),
    "profileAutoUpdateIntervalInvalidValidationDesc":
        MessageLookupByLibrary.simpleMessage("Please enter a valid interval"),
    "profileAutoUpdateIntervalNullValidationDesc":
        MessageLookupByLibrary.simpleMessage(
          "Please enter the auto-update interval",
        ),
    "profileHasUpdate": MessageLookupByLibrary.simpleMessage(
      "The profile has been modified. Turn off auto update?",
    ),
    "profileNameNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Please enter the profile name",
    ),
    "profileUrlInvalidValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid profile URL",
    ),
    "profileUrlNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Please enter the profile URL",
    ),
    "profiles": MessageLookupByLibrary.simpleMessage("Profiles"),
    "profilesSort": MessageLookupByLibrary.simpleMessage("Sort profiles"),
    "project": MessageLookupByLibrary.simpleMessage("Project"),
    "promptCloseConnections": MessageLookupByLibrary.simpleMessage(
      "Close connections prompt",
    ),
    "promptCloseConnectionsDesc": MessageLookupByLibrary.simpleMessage(
      "Ask whether to close connections after changing node",
    ),
    "providers": MessageLookupByLibrary.simpleMessage("External resources"),
    "proxies": MessageLookupByLibrary.simpleMessage("Proxies"),
    "proxiesCount": m27,
    "proxiesEmpty": MessageLookupByLibrary.simpleMessage("Proxies are empty"),
    "proxy": MessageLookupByLibrary.simpleMessage("Proxy"),
    "proxyChains": MessageLookupByLibrary.simpleMessage("Proxy chain"),
    "proxyDetectedAbnormal": MessageLookupByLibrary.simpleMessage(
      "The selected proxies are abnormal",
    ),
    "proxyFilter": MessageLookupByLibrary.simpleMessage("Proxy filter"),
    "proxyGroup": MessageLookupByLibrary.simpleMessage("Proxy group"),
    "proxyGroupDetectedAbnormal": MessageLookupByLibrary.simpleMessage(
      "The current proxy group is abnormal",
    ),
    "proxyGroupEmpty": MessageLookupByLibrary.simpleMessage(
      "Proxy group is empty",
    ),
    "proxyGroupNameDuplicate": MessageLookupByLibrary.simpleMessage(
      "Duplicate proxy group name",
    ),
    "proxyGroupNameEmpty": MessageLookupByLibrary.simpleMessage(
      "Proxy group name cannot be empty",
    ),
    "proxyNameserver": MessageLookupByLibrary.simpleMessage("Proxy nameserver"),
    "proxyNameserverDesc": MessageLookupByLibrary.simpleMessage(
      "Used to resolve proxy node domains",
    ),
    "proxyNameserverPolicy": MessageLookupByLibrary.simpleMessage(
      "Proxy nameserver policy",
    ),
    "proxyNameserverPolicyDesc": MessageLookupByLibrary.simpleMessage(
      "Specify the nameserver policy for proxy nodes",
    ),
    "proxyProvider": MessageLookupByLibrary.simpleMessage("Proxy provider"),
    "proxyProviderDetectedAbnormal": MessageLookupByLibrary.simpleMessage(
      "The selected proxy providers are abnormal",
    ),
    "proxyProviders": MessageLookupByLibrary.simpleMessage("Proxy providers"),
    "proxyProvidersEmpty": MessageLookupByLibrary.simpleMessage(
      "Proxy providers are empty",
    ),
    "proxyProvidersNotEmpty": MessageLookupByLibrary.simpleMessage(
      "Proxy providers cannot be empty",
    ),
    "proxyType": MessageLookupByLibrary.simpleMessage("Proxy type"),
    "pruneCache": MessageLookupByLibrary.simpleMessage("Prune cache"),
    "pureBlackMode": MessageLookupByLibrary.simpleMessage("Pure black mode"),
    "qrcode": MessageLookupByLibrary.simpleMessage("QR code"),
    "qrcodeDesc": MessageLookupByLibrary.simpleMessage(
      "Scan a QR code to obtain a profile",
    ),
    "query": MessageLookupByLibrary.simpleMessage("Query"),
    "queryDns": MessageLookupByLibrary.simpleMessage("Query DNS"),
    "queryRule": MessageLookupByLibrary.simpleMessage("Query rules"),
    "quickFill": MessageLookupByLibrary.simpleMessage("Quick fill"),
    "rainbowScheme": MessageLookupByLibrary.simpleMessage("Rainbow"),
    "random": MessageLookupByLibrary.simpleMessage("Random"),
    "recentRequests": MessageLookupByLibrary.simpleMessage("Recent requests"),
    "recordType": MessageLookupByLibrary.simpleMessage("Record type"),
    "recvMsgX": MessageLookupByLibrary.simpleMessage("Enable RecvMsgX"),
    "recvMsgXDesc": MessageLookupByLibrary.simpleMessage(
      "Receive packets in batches on Darwin",
    ),
    "redirPort": MessageLookupByLibrary.simpleMessage("Redir port"),
    "redo": MessageLookupByLibrary.simpleMessage("Redo"),
    "regexSearch": MessageLookupByLibrary.simpleMessage("Regex search"),
    "relayed": MessageLookupByLibrary.simpleMessage("Relayed"),
    "remote": MessageLookupByLibrary.simpleMessage("Remote"),
    "remoteBackupDesc": MessageLookupByLibrary.simpleMessage(
      "Back up data to WebDAV",
    ),
    "remoteDestination": MessageLookupByLibrary.simpleMessage(
      "Remote destination",
    ),
    "remove": MessageLookupByLibrary.simpleMessage("Remove"),
    "replace": MessageLookupByLibrary.simpleMessage("Replace"),
    "replaceAll": MessageLookupByLibrary.simpleMessage("Replace all"),
    "request": MessageLookupByLibrary.simpleMessage("Request"),
    "requests": MessageLookupByLibrary.simpleMessage("Requests"),
    "requestsDesc": MessageLookupByLibrary.simpleMessage(
      "View recent request records",
    ),
    "reset": MessageLookupByLibrary.simpleMessage("Reset"),
    "resetPageChangesTip": MessageLookupByLibrary.simpleMessage(
      "This page has changes. Are you sure you want to reset?",
    ),
    "resetProfilesAndScripts": MessageLookupByLibrary.simpleMessage(
      "Profiles and scripts",
    ),
    "resetSettingsData": MessageLookupByLibrary.simpleMessage(
      "Application settings",
    ),
    "resetTip": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to reset?",
    ),
    "resources": MessageLookupByLibrary.simpleMessage("Resources"),
    "resourcesDesc": MessageLookupByLibrary.simpleMessage(
      "Information about external resources",
    ),
    "respectRules": MessageLookupByLibrary.simpleMessage("Respect rules"),
    "respectRulesDesc": MessageLookupByLibrary.simpleMessage(
      "DNS connections follow rules; proxy-server-nameserver must be configured",
    ),
    "responseCode": MessageLookupByLibrary.simpleMessage("Response code"),
    "restart": MessageLookupByLibrary.simpleMessage("Restart"),
    "restartCoreTip": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to restart the core?",
    ),
    "restore": MessageLookupByLibrary.simpleMessage("Restore"),
    "restoreAllData": MessageLookupByLibrary.simpleMessage("Restore all data"),
    "restoreException": MessageLookupByLibrary.simpleMessage("Restore error"),
    "restoreFromFileDesc": MessageLookupByLibrary.simpleMessage(
      "Restore data from a file",
    ),
    "restoreFromWebDAVDesc": MessageLookupByLibrary.simpleMessage(
      "Restore data from WebDAV",
    ),
    "restoreHiddenGroups": MessageLookupByLibrary.simpleMessage(
      "Restore hidden",
    ),
    "restoreOnlyConfig": MessageLookupByLibrary.simpleMessage(
      "Restore profiles only",
    ),
    "restoreStrategy": MessageLookupByLibrary.simpleMessage("Restore strategy"),
    "restoreStrategyCompatible": MessageLookupByLibrary.simpleMessage(
      "Compatible",
    ),
    "restoreStrategyOverride": MessageLookupByLibrary.simpleMessage("Override"),
    "restoreSuccess": MessageLookupByLibrary.simpleMessage(
      "Restore successful",
    ),
    "retry": MessageLookupByLibrary.simpleMessage("Retry"),
    "role": MessageLookupByLibrary.simpleMessage("Role"),
    "routeAddress": MessageLookupByLibrary.simpleMessage("Route addresses"),
    "routeAddressDesc": MessageLookupByLibrary.simpleMessage(
      "Configure the listened route addresses",
    ),
    "routeMode": MessageLookupByLibrary.simpleMessage("Route mode"),
    "routeModeBypassPrivate": MessageLookupByLibrary.simpleMessage(
      "Bypass private addresses",
    ),
    "routeModeConfig": MessageLookupByLibrary.simpleMessage("Use config"),
    "routes": MessageLookupByLibrary.simpleMessage("Routes"),
    "routingMark": MessageLookupByLibrary.simpleMessage("Routing mark"),
    "ru": MessageLookupByLibrary.simpleMessage("Russian"),
    "rule": MessageLookupByLibrary.simpleMessage("Rule"),
    "ruleActionAndDesc": MessageLookupByLibrary.simpleMessage(
      "Logical rule AND",
    ),
    "ruleActionDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Match the full domain",
    ),
    "ruleActionDomainKeywordDesc": MessageLookupByLibrary.simpleMessage(
      "Match a domain keyword",
    ),
    "ruleActionDomainRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Match a domain regex",
    ),
    "ruleActionDomainSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Match a domain suffix",
    ),
    "ruleActionDomainWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Wildcard match; only * and ? are supported",
    ),
    "ruleActionDscpDesc": MessageLookupByLibrary.simpleMessage(
      "Match the DSCP mark (tproxy UDP inbound only)",
    ),
    "ruleActionDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "Match the destination port range",
    ),
    "ruleActionGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "Match the IP\'s country code",
    ),
    "ruleActionGeositeDesc": MessageLookupByLibrary.simpleMessage(
      "Match domains in Geosite",
    ),
    "ruleActionInNameDesc": MessageLookupByLibrary.simpleMessage(
      "Match the inbound name",
    ),
    "ruleActionInPortDesc": MessageLookupByLibrary.simpleMessage(
      "Match the inbound port",
    ),
    "ruleActionInTypeDesc": MessageLookupByLibrary.simpleMessage(
      "Match the inbound type",
    ),
    "ruleActionInUserDesc": MessageLookupByLibrary.simpleMessage(
      "Match the inbound username; separate multiple usernames with /",
    ),
    "ruleActionIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "Match the IP\'s ASN",
    ),
    "ruleActionIpCidr6Desc": MessageLookupByLibrary.simpleMessage(
      "Match an IP address range; IP-CIDR6 is just an alias",
    ),
    "ruleActionIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "Match an IP address range",
    ),
    "ruleActionIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Match an IP suffix range",
    ),
    "ruleActionMatchDesc": MessageLookupByLibrary.simpleMessage(
      "Match all requests, no conditions needed",
    ),
    "ruleActionNetworkDesc": MessageLookupByLibrary.simpleMessage(
      "Match TCP or UDP",
    ),
    "ruleActionNotDesc": MessageLookupByLibrary.simpleMessage(
      "Logical rule NOT",
    ),
    "ruleActionOrDesc": MessageLookupByLibrary.simpleMessage("Logical rule OR"),
    "ruleActionProcessNameDesc": MessageLookupByLibrary.simpleMessage(
      "Match by process name; matches the package name on Android",
    ),
    "ruleActionProcessNameRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Match by process name regex; matches the package name on Android",
    ),
    "ruleActionProcessNameWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Match by process name wildcard; only * and ? are supported",
    ),
    "ruleActionProcessPathDesc": MessageLookupByLibrary.simpleMessage(
      "Match by the full process path",
    ),
    "ruleActionProcessPathRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Match by process path regex",
    ),
    "ruleActionProcessPathWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Match by process path wildcard; only * and ? are supported",
    ),
    "ruleActionRematchNameDesc": MessageLookupByLibrary.simpleMessage(
      "Match the rematch name; separate multiple names with /",
    ),
    "ruleActionRuleSetDesc": MessageLookupByLibrary.simpleMessage(
      "Reference a rule set; requires rule-providers",
    ),
    "ruleActionSrcGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "Match the source IP\'s country code",
    ),
    "ruleActionSrcIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "Match the source IP\'s ASN",
    ),
    "ruleActionSrcIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "Match a source IP address range",
    ),
    "ruleActionSrcIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Match a source IP suffix range",
    ),
    "ruleActionSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "Match the source port range",
    ),
    "ruleActionSubRuleDesc": MessageLookupByLibrary.simpleMessage(
      "Match into a sub-rule; mind the parentheses",
    ),
    "ruleActionUidDesc": MessageLookupByLibrary.simpleMessage(
      "Match the Linux user ID",
    ),
    "ruleDisabled": MessageLookupByLibrary.simpleMessage("Disabled"),
    "ruleEmpty": MessageLookupByLibrary.simpleMessage("Rule is empty"),
    "ruleEnabled": MessageLookupByLibrary.simpleMessage("Enabled"),
    "ruleHits": MessageLookupByLibrary.simpleMessage("Hits"),
    "ruleLastHit": MessageLookupByLibrary.simpleMessage("Last hit"),
    "ruleLastMiss": MessageLookupByLibrary.simpleMessage("Last miss"),
    "ruleMisses": MessageLookupByLibrary.simpleMessage("Misses"),
    "ruleName": MessageLookupByLibrary.simpleMessage("Rule name"),
    "ruleQueryDestinationIP": MessageLookupByLibrary.simpleMessage(
      "Destination IP",
    ),
    "ruleQueryInboundName": MessageLookupByLibrary.simpleMessage(
      "Inbound name",
    ),
    "ruleQueryInboundUser": MessageLookupByLibrary.simpleMessage(
      "Inbound user",
    ),
    "ruleQueryInvalidIP": MessageLookupByLibrary.simpleMessage(
      "Enter a valid IP address.",
    ),
    "ruleQueryNoMatch": MessageLookupByLibrary.simpleMessage(
      "No rule matched (mode policy or DIRECT fallback)",
    ),
    "ruleQueryNumberRange": m28,
    "ruleQueryPortInvalid": MessageLookupByLibrary.simpleMessage(
      "Enter a port between 1 and 65535.",
    ),
    "ruleQueryProcessPath": MessageLookupByLibrary.simpleMessage(
      "Process path",
    ),
    "ruleQuerySniffHost": MessageLookupByLibrary.simpleMessage(
      "Sniffed domain",
    ),
    "ruleQuerySourcePort": MessageLookupByLibrary.simpleMessage("Source port"),
    "ruleQueryTarget": MessageLookupByLibrary.simpleMessage(
      "Domain or IP address",
    ),
    "ruleSet": MessageLookupByLibrary.simpleMessage("Rule set"),
    "ruleTarget": MessageLookupByLibrary.simpleMessage("Rule target"),
    "ruleType": MessageLookupByLibrary.simpleMessage("Rule type"),
    "ruleUpdateFailed": MessageLookupByLibrary.simpleMessage(
      "Could not change the rule. The configuration may have changed; refresh and try again.",
    ),
    "rules": MessageLookupByLibrary.simpleMessage("Rules"),
    "rulesCount": m29,
    "rulesDesc": MessageLookupByLibrary.simpleMessage(
      "View rules and matching statistics",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Save"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("Save the changes?"),
    "script": MessageLookupByLibrary.simpleMessage("Script"),
    "scriptModeDesc": MessageLookupByLibrary.simpleMessage(
      "Script mode: uses external extension scripts to override the configuration in one click",
    ),
    "scrollToSelected": MessageLookupByLibrary.simpleMessage(
      "Scroll to selected",
    ),
    "search": MessageLookupByLibrary.simpleMessage("Search"),
    "seconds": MessageLookupByLibrary.simpleMessage("seconds"),
    "secondsCount": m30,
    "selectAll": MessageLookupByLibrary.simpleMessage("Select all"),
    "selectMatchTarget": MessageLookupByLibrary.simpleMessage(
      "Select MATCH-TARGET",
    ),
    "selectProxies": MessageLookupByLibrary.simpleMessage("Select proxies"),
    "selectProxyProviders": MessageLookupByLibrary.simpleMessage(
      "Select proxy providers",
    ),
    "selectRemoteBackup": MessageLookupByLibrary.simpleMessage(
      "Select a backup",
    ),
    "selectRuleSet": MessageLookupByLibrary.simpleMessage(
      "Please select a rule set",
    ),
    "selectSplitStrategy": MessageLookupByLibrary.simpleMessage(
      "Please select a split strategy",
    ),
    "selectSubRule": MessageLookupByLibrary.simpleMessage(
      "Please select a sub-rule",
    ),
    "selected": MessageLookupByLibrary.simpleMessage("Selected"),
    "selectedCountTitle": m31,
    "sendMsgX": MessageLookupByLibrary.simpleMessage("Enable SendMsgX"),
    "sendMsgXDesc": MessageLookupByLibrary.simpleMessage(
      "Send packets in batches on Darwin",
    ),
    "server": MessageLookupByLibrary.simpleMessage("Server"),
    "settings": MessageLookupByLibrary.simpleMessage("Settings"),
    "show": MessageLookupByLibrary.simpleMessage("Show"),
    "showHiddenGroups": MessageLookupByLibrary.simpleMessage("Show hidden"),
    "showLess": MessageLookupByLibrary.simpleMessage("Collapse"),
    "showMore": MessageLookupByLibrary.simpleMessage("Expand"),
    "showNotificationStopAction": MessageLookupByLibrary.simpleMessage(
      "Stop button in notification",
    ),
    "showNotificationStopActionDesc": MessageLookupByLibrary.simpleMessage(
      "Show a stop button on the persistent notification. Turn it off if your system keeps the notification expanded because of it",
    ),
    "showPassword": MessageLookupByLibrary.simpleMessage("Show password"),
    "showQuickSettingsProfileName": MessageLookupByLibrary.simpleMessage(
      "Show current profile name",
    ),
    "showQuickSettingsProfileNameDesc": MessageLookupByLibrary.simpleMessage(
      "Show profile name on the quick toggle when connected",
    ),
    "showTrayProxySelection": MessageLookupByLibrary.simpleMessage(
      "Show proxy selection in tray",
    ),
    "showTrayProxySelectionDesc": MessageLookupByLibrary.simpleMessage(
      "Show proxy groups and nodes in the tray menu for quick switching",
    ),
    "showUnavailable": MessageLookupByLibrary.simpleMessage("Show timeout"),
    "shrink": MessageLookupByLibrary.simpleMessage("Compact"),
    "signIn": MessageLookupByLibrary.simpleMessage("Sign in"),
    "signOut": MessageLookupByLibrary.simpleMessage("Sign out"),
    "signedIn": MessageLookupByLibrary.simpleMessage("Signed in"),
    "silentLaunch": MessageLookupByLibrary.simpleMessage("Silent launch"),
    "silentLaunchDesc": MessageLookupByLibrary.simpleMessage(
      "Start in the background",
    ),
    "size": MessageLookupByLibrary.simpleMessage("Size"),
    "skipDomain": MessageLookupByLibrary.simpleMessage("Skip domains"),
    "skipDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Never sniff these domains",
    ),
    "skipDstAddress": MessageLookupByLibrary.simpleMessage(
      "Skip destination addresses",
    ),
    "skipDstAddressDesc": MessageLookupByLibrary.simpleMessage(
      "Do not sniff connections to these IP ranges",
    ),
    "skipSrcAddress": MessageLookupByLibrary.simpleMessage(
      "Skip source addresses",
    ),
    "skipSrcAddressDesc": MessageLookupByLibrary.simpleMessage(
      "Do not sniff connections from these IP ranges",
    ),
    "small": MessageLookupByLibrary.simpleMessage("Small"),
    "sniffExceptions": MessageLookupByLibrary.simpleMessage("Exceptions"),
    "sniffPorts": MessageLookupByLibrary.simpleMessage("Ports"),
    "sniffPortsDesc": MessageLookupByLibrary.simpleMessage(
      "Ports or ranges such as 8080-8880; empty sniffs every port",
    ),
    "sniffProtocols": MessageLookupByLibrary.simpleMessage("Protocols"),
    "sniffer": MessageLookupByLibrary.simpleMessage("Sniffer"),
    "snifferDesc": MessageLookupByLibrary.simpleMessage(
      "Update domain sniffing settings",
    ),
    "snifferStatusDesc": MessageLookupByLibrary.simpleMessage(
      "Read the domain from HTTP, TLS and QUIC traffic",
    ),
    "socksPort": MessageLookupByLibrary.simpleMessage("SOCKS port"),
    "sort": MessageLookupByLibrary.simpleMessage("Sort"),
    "source": MessageLookupByLibrary.simpleMessage("Source"),
    "sourceIp": MessageLookupByLibrary.simpleMessage("Source IP"),
    "specialProxy": MessageLookupByLibrary.simpleMessage("Special proxy"),
    "specialRules": MessageLookupByLibrary.simpleMessage("Special rules"),
    "speedStatistics": MessageLookupByLibrary.simpleMessage("Speed statistics"),
    "splitStrategy": MessageLookupByLibrary.simpleMessage("Split strategy"),
    "splitStrategyNotEmpty": MessageLookupByLibrary.simpleMessage(
      "Split strategy cannot be empty",
    ),
    "ssidsEmpty": MessageLookupByLibrary.simpleMessage("SSIDs are empty"),
    "stackMode": MessageLookupByLibrary.simpleMessage("Stack mode"),
    "standard": MessageLookupByLibrary.simpleMessage("Standard"),
    "standardModeDesc": MessageLookupByLibrary.simpleMessage(
      "Standard mode: overrides the basic configuration and offers simple rule additions",
    ),
    "start": MessageLookupByLibrary.simpleMessage("Start"),
    "startFromScratch": MessageLookupByLibrary.simpleMessage(
      "Start from scratch",
    ),
    "startVpn": MessageLookupByLibrary.simpleMessage("Starting VPN..."),
    "startupAndBackground": MessageLookupByLibrary.simpleMessage(
      "Startup and background",
    ),
    "status": MessageLookupByLibrary.simpleMessage("Status"),
    "statusDesc": MessageLookupByLibrary.simpleMessage(
      "When disabled, the system DNS is used",
    ),
    "stop": MessageLookupByLibrary.simpleMessage("Stop"),
    "stopVpn": MessageLookupByLibrary.simpleMessage("Stopping VPN..."),
    "stopped": MessageLookupByLibrary.simpleMessage("Stopped"),
    "strictRoute": MessageLookupByLibrary.simpleMessage("Strict route"),
    "strictRouteDesc": MessageLookupByLibrary.simpleMessage(
      "Use TUN strict routing mode",
    ),
    "style": MessageLookupByLibrary.simpleMessage("Style"),
    "styleSettings": MessageLookupByLibrary.simpleMessage("Style settings"),
    "subRule": MessageLookupByLibrary.simpleMessage("Sub-rule"),
    "subRuleEmpty": MessageLookupByLibrary.simpleMessage("Sub-rule is empty"),
    "subRuleNotEmpty": MessageLookupByLibrary.simpleMessage(
      "Sub-rule cannot be empty",
    ),
    "submit": MessageLookupByLibrary.simpleMessage("Submit"),
    "subscriptionInfo": MessageLookupByLibrary.simpleMessage(
      "Subscription info",
    ),
    "sudoPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Enter your password for sudo",
    ),
    "suspendSupport": MessageLookupByLibrary.simpleMessage("Suspend support"),
    "suspendSupportDesc": MessageLookupByLibrary.simpleMessage(
      "Suspend the core while the device is idle to reduce battery usage",
    ),
    "suspended": MessageLookupByLibrary.simpleMessage("Suspended..."),
    "swipeToSwitchPage": MessageLookupByLibrary.simpleMessage(
      "Swipe to switch pages",
    ),
    "sync": MessageLookupByLibrary.simpleMessage("Sync"),
    "system": MessageLookupByLibrary.simpleMessage("System"),
    "systemApp": MessageLookupByLibrary.simpleMessage("System apps"),
    "systemProxy": MessageLookupByLibrary.simpleMessage("System proxy"),
    "systemProxyDesc": MessageLookupByLibrary.simpleMessage(
      "Set the system HTTP proxy",
    ),
    "tab": MessageLookupByLibrary.simpleMessage("Tab"),
    "tabAnimation": MessageLookupByLibrary.simpleMessage("Tab animation"),
    "tabAnimationDesc": MessageLookupByLibrary.simpleMessage(
      "Only effective in mobile view",
    ),
    "tailscaleActive": MessageLookupByLibrary.simpleMessage("Active"),
    "tailscaleCurrentEndpoint": MessageLookupByLibrary.simpleMessage(
      "Current endpoint",
    ),
    "tailscaleDnsName": MessageLookupByLibrary.simpleMessage("DNS name"),
    "tailscaleEndpoints": MessageLookupByLibrary.simpleMessage("Endpoints"),
    "tailscaleExitNode": MessageLookupByLibrary.simpleMessage("Exit node"),
    "tailscaleExitNodeAvailable": MessageLookupByLibrary.simpleMessage(
      "Exit node available",
    ),
    "tailscaleHealth": MessageLookupByLibrary.simpleMessage("Health"),
    "tailscaleHealthWarnings": MessageLookupByLibrary.simpleMessage(
      "Health warnings",
    ),
    "tailscaleKeyExpired": MessageLookupByLibrary.simpleMessage("Key expired"),
    "tailscaleKeyExpiry": MessageLookupByLibrary.simpleMessage("Key expiry"),
    "tailscaleLastHandshake": MessageLookupByLibrary.simpleMessage(
      "Last handshake",
    ),
    "tailscaleLastSeen": MessageLookupByLibrary.simpleMessage("Last seen"),
    "tailscaleNeedsMachineAuth": MessageLookupByLibrary.simpleMessage(
      "Device approval required",
    ),
    "tailscaleNodeKey": MessageLookupByLibrary.simpleMessage("Node key"),
    "tailscaleRelay": MessageLookupByLibrary.simpleMessage("DERP relay"),
    "tailscaleSubnets": MessageLookupByLibrary.simpleMessage("Subnets"),
    "tailscaleTags": MessageLookupByLibrary.simpleMessage("Tags"),
    "tapToAuthorize": MessageLookupByLibrary.simpleMessage("Tap to authorize"),
    "tcpConcurrent": MessageLookupByLibrary.simpleMessage("TCP concurrent"),
    "tcpConcurrentDesc": MessageLookupByLibrary.simpleMessage(
      "Allow concurrent TCP connections",
    ),
    "testInterval": MessageLookupByLibrary.simpleMessage("Test interval"),
    "testUrl": MessageLookupByLibrary.simpleMessage("Test URL"),
    "testWhenUsed": MessageLookupByLibrary.simpleMessage("Test when used"),
    "textReplacement": MessageLookupByLibrary.simpleMessage(
      "Text replacement:",
    ),
    "textScale": MessageLookupByLibrary.simpleMessage("Text scaling"),
    "theme": MessageLookupByLibrary.simpleMessage("Theme"),
    "themeColor": MessageLookupByLibrary.simpleMessage("Theme color"),
    "themeDesc": MessageLookupByLibrary.simpleMessage(
      "Set dark mode and adjust colors",
    ),
    "themeMode": MessageLookupByLibrary.simpleMessage("Theme mode"),
    "tight": MessageLookupByLibrary.simpleMessage("Tight"),
    "time": MessageLookupByLibrary.simpleMessage("Time"),
    "timeout": MessageLookupByLibrary.simpleMessage("Timeout"),
    "tip": MessageLookupByLibrary.simpleMessage("Tip"),
    "toggle": MessageLookupByLibrary.simpleMessage("Toggle"),
    "toggleLabel": MessageLookupByLibrary.simpleMessage("Toggle labels"),
    "tonalSpotScheme": MessageLookupByLibrary.simpleMessage("Tonal spot"),
    "tools": MessageLookupByLibrary.simpleMessage("Tools"),
    "torch": MessageLookupByLibrary.simpleMessage("Flashlight"),
    "totalTraffic": MessageLookupByLibrary.simpleMessage("Total traffic"),
    "tproxyPort": MessageLookupByLibrary.simpleMessage("TProxy port"),
    "trafficBoth": MessageLookupByLibrary.simpleMessage("Both"),
    "trafficUsage": MessageLookupByLibrary.simpleMessage("Traffic usage"),
    "tun": MessageLookupByLibrary.simpleMessage("TUN"),
    "tunAdvanced": MessageLookupByLibrary.simpleMessage("Advanced TUN"),
    "tunAdvancedDesc": MessageLookupByLibrary.simpleMessage(
      "Override the profile\'s TUN options; unset items follow the profile",
    ),
    "tunAutoDetectInterface": MessageLookupByLibrary.simpleMessage(
      "Auto detect interface",
    ),
    "tunAutoRedirect": MessageLookupByLibrary.simpleMessage("Auto redirect"),
    "tunAutoRedirectFallbackRuleIndex": MessageLookupByLibrary.simpleMessage(
      "Auto redirect fallback rule index",
    ),
    "tunAutoRedirectInputMark": MessageLookupByLibrary.simpleMessage(
      "Auto redirect input mark",
    ),
    "tunAutoRedirectOutputMark": MessageLookupByLibrary.simpleMessage(
      "Auto redirect output mark",
    ),
    "tunAutoRoute": MessageLookupByLibrary.simpleMessage("Auto route"),
    "tunAutoRouteDesc": MessageLookupByLibrary.simpleMessage(
      "Configure system routes automatically; traffic does not enter TUN when off",
    ),
    "tunDesc": MessageLookupByLibrary.simpleMessage(
      "Only effective in administrator mode",
    ),
    "tunDevice": MessageLookupByLibrary.simpleMessage("TUN device name"),
    "tunDnsHijackFormatTip": MessageLookupByLibrary.simpleMessage(
      "Use address:port, e.g. any:53 or 8.8.8.8:53",
    ),
    "tunDnsMode": MessageLookupByLibrary.simpleMessage("System DNS mode"),
    "tunDnsModeDisabled": MessageLookupByLibrary.simpleMessage("Disabled"),
    "tunDnsModeHijack": MessageLookupByLibrary.simpleMessage("Hijack"),
    "tunDnsModeNative": MessageLookupByLibrary.simpleMessage("Native"),
    "tunExcludeDstPort": MessageLookupByLibrary.simpleMessage(
      "Exclude destination ports",
    ),
    "tunExcludeDstPortRange": MessageLookupByLibrary.simpleMessage(
      "Exclude destination port ranges",
    ),
    "tunExcludeInterface": MessageLookupByLibrary.simpleMessage(
      "Exclude interfaces",
    ),
    "tunExcludeMacAddress": MessageLookupByLibrary.simpleMessage(
      "Exclude MAC addresses",
    ),
    "tunExcludeSrcPort": MessageLookupByLibrary.simpleMessage(
      "Exclude source ports",
    ),
    "tunExcludeSrcPortRange": MessageLookupByLibrary.simpleMessage(
      "Exclude source port ranges",
    ),
    "tunExcludeUid": MessageLookupByLibrary.simpleMessage("Exclude UIDs"),
    "tunExcludeUidRange": MessageLookupByLibrary.simpleMessage(
      "Exclude UID ranges",
    ),
    "tunFilter": MessageLookupByLibrary.simpleMessage("Filter"),
    "tunGsoMaxSize": MessageLookupByLibrary.simpleMessage("GSO max size"),
    "tunIcmpTimeout": MessageLookupByLibrary.simpleMessage("ICMP timeout"),
    "tunIncludeInterface": MessageLookupByLibrary.simpleMessage(
      "Include interfaces",
    ),
    "tunIncludeMacAddress": MessageLookupByLibrary.simpleMessage(
      "Include MAC addresses",
    ),
    "tunIncludeUid": MessageLookupByLibrary.simpleMessage("Include UIDs"),
    "tunIncludeUidRange": MessageLookupByLibrary.simpleMessage(
      "Include UID ranges",
    ),
    "tunInet6Address": MessageLookupByLibrary.simpleMessage("IPv6 address"),
    "tunIproute2RuleIndex": MessageLookupByLibrary.simpleMessage(
      "iproute2 rule index",
    ),
    "tunIproute2TableIndex": MessageLookupByLibrary.simpleMessage(
      "iproute2 table index",
    ),
    "tunLoopbackAddress": MessageLookupByLibrary.simpleMessage(
      "Loopback address",
    ),
    "tunMultiQueue": MessageLookupByLibrary.simpleMessage("Multi-queue"),
    "tunRouteAddressSet": MessageLookupByLibrary.simpleMessage(
      "Route address rule sets",
    ),
    "tunRouteExcludeAddress": MessageLookupByLibrary.simpleMessage(
      "Route exclude address",
    ),
    "tunRouteExcludeAddressSet": MessageLookupByLibrary.simpleMessage(
      "Route exclude address rule sets",
    ),
    "tunUdpTimeout": MessageLookupByLibrary.simpleMessage("UDP timeout"),
    "turnOff": MessageLookupByLibrary.simpleMessage("Turn off"),
    "turnOn": MessageLookupByLibrary.simpleMessage("Turn on"),
    "tvMode": MessageLookupByLibrary.simpleMessage("TV mode"),
    "tvModeDesc": MessageLookupByLibrary.simpleMessage(
      "Use the remote-friendly layout on this device",
    ),
    "uiUpdateIdleInterval": MessageLookupByLibrary.simpleMessage(
      "Idle update interval",
    ),
    "uiUpdateIdleWhenUnfocused": MessageLookupByLibrary.simpleMessage(
      "Idle when unfocused",
    ),
    "uiUpdateIdleWhenUnfocusedDesc": MessageLookupByLibrary.simpleMessage(
      "Use the idle update interval when the app window loses focus",
    ),
    "uiUpdateInterval": MessageLookupByLibrary.simpleMessage(
      "UI info update interval",
    ),
    "uiUpdateIntervalDesc": m32,
    "uiUpdateIntervalIdleDisabledDesc": m33,
    "unauthorized": MessageLookupByLibrary.simpleMessage("Unauthorized"),
    "undo": MessageLookupByLibrary.simpleMessage("Undo"),
    "unifiedDelay": MessageLookupByLibrary.simpleMessage("Unified delay"),
    "unifiedDelayDesc": MessageLookupByLibrary.simpleMessage(
      "Remove extra delays such as handshakes",
    ),
    "uninitialized": MessageLookupByLibrary.simpleMessage("Uninitialized"),
    "unknown": MessageLookupByLibrary.simpleMessage("Unknown"),
    "unknownBackupVariable": MessageLookupByLibrary.simpleMessage(
      "Unknown variable. Choose one of the variables below.",
    ),
    "unknownNetworkError": MessageLookupByLibrary.simpleMessage(
      "Unknown network error",
    ),
    "unmaximize": MessageLookupByLibrary.simpleMessage("Restore down"),
    "unnamed": MessageLookupByLibrary.simpleMessage("Unnamed"),
    "unpinWindow": MessageLookupByLibrary.simpleMessage("Unpin window"),
    "update": MessageLookupByLibrary.simpleMessage("Update"),
    "updateChecksumMismatch": MessageLookupByLibrary.simpleMessage(
      "The downloaded file does not match the published checksum and was discarded.",
    ),
    "updateDownloading": MessageLookupByLibrary.simpleMessage(
      "Downloading update",
    ),
    "updateInstallFailed": MessageLookupByLibrary.simpleMessage(
      "The installer could not be started.",
    ),
    "updateInstallPermission": MessageLookupByLibrary.simpleMessage(
      "FlClash was not allowed to install apps, so the update was not installed.",
    ),
    "updateNotWritable": MessageLookupByLibrary.simpleMessage(
      "FlClash cannot write to the folder it is installed in. Download the update manually.",
    ),
    "updateNow": MessageLookupByLibrary.simpleMessage("Update now"),
    "upload": MessageLookupByLibrary.simpleMessage("Upload"),
    "uploadSpeed": MessageLookupByLibrary.simpleMessage("Upload speed"),
    "uploadTraffic": MessageLookupByLibrary.simpleMessage("Upload traffic"),
    "url": MessageLookupByLibrary.simpleMessage("URL"),
    "urlDesc": MessageLookupByLibrary.simpleMessage(
      "Obtain a profile from a URL",
    ),
    "urlTip": m34,
    "useHosts": MessageLookupByLibrary.simpleMessage("Use hosts"),
    "useHostsDesc": MessageLookupByLibrary.simpleMessage(
      "Checks the hosts entries in the configuration before querying upstream DNS servers",
    ),
    "useSystemHosts": MessageLookupByLibrary.simpleMessage("Use system hosts"),
    "useSystemHostsDesc": MessageLookupByLibrary.simpleMessage(
      "Checks the operating system\'s hosts file when resolving domain names",
    ),
    "usedTraffic": MessageLookupByLibrary.simpleMessage("Used traffic"),
    "userAgent": MessageLookupByLibrary.simpleMessage("User-Agent"),
    "value": MessageLookupByLibrary.simpleMessage("Value"),
    "version": MessageLookupByLibrary.simpleMessage("Version"),
    "vibrantScheme": MessageLookupByLibrary.simpleMessage("Vibrant"),
    "view": MessageLookupByLibrary.simpleMessage("View"),
    "vpnConfigChangeDetected": MessageLookupByLibrary.simpleMessage(
      "VPN-related configuration change detected",
    ),
    "vpnEnableDesc": MessageLookupByLibrary.simpleMessage(
      "Route all system traffic through VpnService automatically",
    ),
    "vpnTip": MessageLookupByLibrary.simpleMessage(
      "Changes take effect after restarting the VPN",
    ),
    "webDAVConfiguration": MessageLookupByLibrary.simpleMessage(
      "WebDAV configuration",
    ),
    "whitelistMode": MessageLookupByLibrary.simpleMessage("Whitelist mode"),
    "writeToSystem": MessageLookupByLibrary.simpleMessage("Write to system"),
    "writeToSystemDesc": MessageLookupByLibrary.simpleMessage(
      "Also set the system clock",
    ),
    "yearsAgo": m35,
    "yes": MessageLookupByLibrary.simpleMessage("Yes"),
    "zhCN": MessageLookupByLibrary.simpleMessage("Simplified Chinese"),
    "zhTW": MessageLookupByLibrary.simpleMessage("Traditional Chinese"),
  };
}
