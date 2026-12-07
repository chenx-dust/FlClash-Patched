// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class AppLocalizations {
  AppLocalizations();

  static AppLocalizations? _current;

  static AppLocalizations get current {
    assert(
      _current != null,
      'No instance of AppLocalizations was loaded. Try to initialize the AppLocalizations delegate before accessing AppLocalizations.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<AppLocalizations> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = AppLocalizations();
      AppLocalizations._current = instance;

      return instance;
    });
  }

  static AppLocalizations of(BuildContext context) {
    final instance = AppLocalizations.maybeOf(context);
    assert(
      instance != null,
      'No instance of AppLocalizations present in the widget tree. Did you add AppLocalizations.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static AppLocalizations? maybeOf(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  /// `Source port`
  String get ruleQuerySourcePort {
    return Intl.message(
      'Source port',
      name: 'ruleQuerySourcePort',
      desc: '',
      args: [],
    );
  }

  /// `Destination IP`
  String get ruleQueryDestinationIP {
    return Intl.message(
      'Destination IP',
      name: 'ruleQueryDestinationIP',
      desc: '',
      args: [],
    );
  }

  /// `Process path`
  String get ruleQueryProcessPath {
    return Intl.message(
      'Process path',
      name: 'ruleQueryProcessPath',
      desc: '',
      args: [],
    );
  }

  /// `Inbound name`
  String get ruleQueryInboundName {
    return Intl.message(
      'Inbound name',
      name: 'ruleQueryInboundName',
      desc: '',
      args: [],
    );
  }

  /// `Inbound user`
  String get ruleQueryInboundUser {
    return Intl.message(
      'Inbound user',
      name: 'ruleQueryInboundUser',
      desc: '',
      args: [],
    );
  }

  /// `Sniffed domain`
  String get ruleQuerySniffHost {
    return Intl.message(
      'Sniffed domain',
      name: 'ruleQuerySniffHost',
      desc: '',
      args: [],
    );
  }

  /// `Enter a valid IP address.`
  String get ruleQueryInvalidIP {
    return Intl.message(
      'Enter a valid IP address.',
      name: 'ruleQueryInvalidIP',
      desc: '',
      args: [],
    );
  }

  /// `Enter an integer between 0 and {maximum}.`
  String ruleQueryNumberRange(Object maximum) {
    return Intl.message(
      'Enter an integer between 0 and $maximum.',
      name: 'ruleQueryNumberRange',
      desc: '',
      args: [maximum],
    );
  }

  /// `Query rules`
  String get queryRule {
    return Intl.message('Query rules', name: 'queryRule', desc: '', args: []);
  }

  /// `Domain or IP address`
  String get ruleQueryTarget {
    return Intl.message(
      'Domain or IP address',
      name: 'ruleQueryTarget',
      desc: '',
      args: [],
    );
  }

  /// `Enter a port between 1 and 65535.`
  String get ruleQueryPortInvalid {
    return Intl.message(
      'Enter a port between 1 and 65535.',
      name: 'ruleQueryPortInvalid',
      desc: '',
      args: [],
    );
  }

  /// `No rule matched (mode policy or DIRECT fallback)`
  String get ruleQueryNoMatch {
    return Intl.message(
      'No rule matched (mode policy or DIRECT fallback)',
      name: 'ruleQueryNoMatch',
      desc: '',
      args: [],
    );
  }

  /// `Rule`
  String get rule {
    return Intl.message('Rule', name: 'rule', desc: '', args: []);
  }

  /// `Rules`
  String get rules {
    return Intl.message('Rules', name: 'rules', desc: '', args: []);
  }

  /// `Global`
  String get global {
    return Intl.message('Global', name: 'global', desc: '', args: []);
  }

  /// `Direct`
  String get direct {
    return Intl.message('Direct', name: 'direct', desc: '', args: []);
  }

  /// `Dashboard`
  String get dashboard {
    return Intl.message('Dashboard', name: 'dashboard', desc: '', args: []);
  }

  /// `Proxies`
  String get proxies {
    return Intl.message('Proxies', name: 'proxies', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Profiles`
  String get profiles {
    return Intl.message('Profiles', name: 'profiles', desc: '', args: []);
  }

  /// `Tools`
  String get tools {
    return Intl.message('Tools', name: 'tools', desc: '', args: []);
  }

  /// `Logs`
  String get logs {
    return Intl.message('Logs', name: 'logs', desc: '', args: []);
  }

  /// `Captured log records`
  String get logsDesc {
    return Intl.message(
      'Captured log records',
      name: 'logsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Resources`
  String get resources {
    return Intl.message('Resources', name: 'resources', desc: '', args: []);
  }

  /// `Information about external resources`
  String get resourcesDesc {
    return Intl.message(
      'Information about external resources',
      name: 'resourcesDesc',
      desc: '',
      args: [],
    );
  }

  /// `Traffic usage`
  String get trafficUsage {
    return Intl.message(
      'Traffic usage',
      name: 'trafficUsage',
      desc: '',
      args: [],
    );
  }

  /// `Node traffic`
  String get nodeTrafficUsage {
    return Intl.message(
      'Node traffic',
      name: 'nodeTrafficUsage',
      desc: '',
      args: [],
    );
  }

  /// `Both`
  String get trafficBoth {
    return Intl.message('Both', name: 'trafficBoth', desc: '', args: []);
  }

  /// `Unable to read traffic. Retrying…`
  String get nodeTrafficReadFailed {
    return Intl.message(
      'Unable to read traffic. Retrying…',
      name: 'nodeTrafficReadFailed',
      desc: '',
      args: [],
    );
  }

  /// `Network speed`
  String get networkSpeed {
    return Intl.message(
      'Network speed',
      name: 'networkSpeed',
      desc: '',
      args: [],
    );
  }

  /// `Outbound mode`
  String get outboundMode {
    return Intl.message(
      'Outbound mode',
      name: 'outboundMode',
      desc: '',
      args: [],
    );
  }

  /// `Network detection`
  String get networkDetection {
    return Intl.message(
      'Network detection',
      name: 'networkDetection',
      desc: '',
      args: [],
    );
  }

  /// `Upload`
  String get upload {
    return Intl.message('Upload', name: 'upload', desc: '', args: []);
  }

  /// `Download`
  String get download {
    return Intl.message('Download', name: 'download', desc: '', args: []);
  }

  /// `Used traffic`
  String get usedTraffic {
    return Intl.message(
      'Used traffic',
      name: 'usedTraffic',
      desc: '',
      args: [],
    );
  }

  /// `Total traffic`
  String get totalTraffic {
    return Intl.message(
      'Total traffic',
      name: 'totalTraffic',
      desc: '',
      args: [],
    );
  }

  /// `Expiration time`
  String get expireTime {
    return Intl.message(
      'Expiration time',
      name: 'expireTime',
      desc: '',
      args: [],
    );
  }

  /// `No profiles yet, please add one first`
  String get nullProfileDesc {
    return Intl.message(
      'No profiles yet, please add one first',
      name: 'nullProfileDesc',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Default`
  String get defaultText {
    return Intl.message('Default', name: 'defaultText', desc: '', args: []);
  }

  /// `More`
  String get more {
    return Intl.message('More', name: 'more', desc: '', args: []);
  }

  /// `Other`
  String get other {
    return Intl.message('Other', name: 'other', desc: '', args: []);
  }

  /// `About`
  String get about {
    return Intl.message('About', name: 'about', desc: '', args: []);
  }

  /// `English`
  String get en {
    return Intl.message('English', name: 'en', desc: '', args: []);
  }

  /// `Japanese`
  String get ja {
    return Intl.message('Japanese', name: 'ja', desc: '', args: []);
  }

  /// `Russian`
  String get ru {
    return Intl.message('Russian', name: 'ru', desc: '', args: []);
  }

  /// `Simplified Chinese`
  String get zhCN {
    return Intl.message('Simplified Chinese', name: 'zhCN', desc: '', args: []);
  }

  /// `Traditional Chinese`
  String get zhTW {
    return Intl.message(
      'Traditional Chinese',
      name: 'zhTW',
      desc: '',
      args: [],
    );
  }

  /// `Theme`
  String get theme {
    return Intl.message('Theme', name: 'theme', desc: '', args: []);
  }

  /// `Set dark mode and adjust colors`
  String get themeDesc {
    return Intl.message(
      'Set dark mode and adjust colors',
      name: 'themeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Override`
  String get override {
    return Intl.message('Override', name: 'override', desc: '', args: []);
  }

  /// `Allow LAN`
  String get allowLan {
    return Intl.message('Allow LAN', name: 'allowLan', desc: '', args: []);
  }

  /// `Allow proxy access over the LAN`
  String get allowLanDesc {
    return Intl.message(
      'Allow proxy access over the LAN',
      name: 'allowLanDesc',
      desc: '',
      args: [],
    );
  }

  /// `TUN`
  String get tun {
    return Intl.message('TUN', name: 'tun', desc: '', args: []);
  }

  /// `Only effective in administrator mode`
  String get tunDesc {
    return Intl.message(
      'Only effective in administrator mode',
      name: 'tunDesc',
      desc: '',
      args: [],
    );
  }

  /// `Minimize on exit`
  String get minimizeOnExit {
    return Intl.message(
      'Minimize on exit',
      name: 'minimizeOnExit',
      desc: '',
      args: [],
    );
  }

  /// `Override the default system exit behavior`
  String get minimizeOnExitDesc {
    return Intl.message(
      'Override the default system exit behavior',
      name: 'minimizeOnExitDesc',
      desc: '',
      args: [],
    );
  }

  /// `Back to dashboard`
  String get backToDashboard {
    return Intl.message(
      'Back to dashboard',
      name: 'backToDashboard',
      desc: '',
      args: [],
    );
  }

  /// `Return to the dashboard before exiting`
  String get backToDashboardDesc {
    return Intl.message(
      'Return to the dashboard before exiting',
      name: 'backToDashboardDesc',
      desc: '',
      args: [],
    );
  }

  /// `TV mode`
  String get tvMode {
    return Intl.message('TV mode', name: 'tvMode', desc: '', args: []);
  }

  /// `Use the remote-friendly layout on this device`
  String get tvModeDesc {
    return Intl.message(
      'Use the remote-friendly layout on this device',
      name: 'tvModeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Auto launch`
  String get autoLaunch {
    return Intl.message('Auto launch', name: 'autoLaunch', desc: '', args: []);
  }

  /// `Launch automatically at system startup`
  String get autoLaunchDesc {
    return Intl.message(
      'Launch automatically at system startup',
      name: 'autoLaunchDesc',
      desc: '',
      args: [],
    );
  }

  /// `Silent launch`
  String get silentLaunch {
    return Intl.message(
      'Silent launch',
      name: 'silentLaunch',
      desc: '',
      args: [],
    );
  }

  /// `Start in the background`
  String get silentLaunchDesc {
    return Intl.message(
      'Start in the background',
      name: 'silentLaunchDesc',
      desc: '',
      args: [],
    );
  }

  /// `Auto run`
  String get autoRun {
    return Intl.message('Auto run', name: 'autoRun', desc: '', args: []);
  }

  /// `Run automatically when the app opens`
  String get autoRunDesc {
    return Intl.message(
      'Run automatically when the app opens',
      name: 'autoRunDesc',
      desc: '',
      args: [],
    );
  }

  /// `Logcat`
  String get logcat {
    return Intl.message('Logcat', name: 'logcat', desc: '', args: []);
  }

  /// `Disabling hides the log entry point`
  String get logcatDesc {
    return Intl.message(
      'Disabling hides the log entry point',
      name: 'logcatDesc',
      desc: '',
      args: [],
    );
  }

  /// `Auto check for updates`
  String get autoCheckUpdate {
    return Intl.message(
      'Auto check for updates',
      name: 'autoCheckUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Check for updates automatically when the app starts`
  String get autoCheckUpdateDesc {
    return Intl.message(
      'Check for updates automatically when the app starts',
      name: 'autoCheckUpdateDesc',
      desc: '',
      args: [],
    );
  }

  /// `Verify TLS certificates`
  String get checkCertificate {
    return Intl.message(
      'Verify TLS certificates',
      name: 'checkCertificate',
      desc: '',
      args: [],
    );
  }

  /// `Reject untrusted certificates. Turning this off exposes subscriptions and backups to man-in-the-middle attacks`
  String get checkCertificateDesc {
    return Intl.message(
      'Reject untrusted certificates. Turning this off exposes subscriptions and backups to man-in-the-middle attacks',
      name: 'checkCertificateDesc',
      desc: '',
      args: [],
    );
  }

  /// `Access control`
  String get accessControl {
    return Intl.message(
      'Access control',
      name: 'accessControl',
      desc: '',
      args: [],
    );
  }

  /// `Control which apps use the proxy`
  String get accessControlDesc {
    return Intl.message(
      'Control which apps use the proxy',
      name: 'accessControlDesc',
      desc: '',
      args: [],
    );
  }

  /// `Application`
  String get application {
    return Intl.message('Application', name: 'application', desc: '', args: []);
  }

  /// `Adjust application settings`
  String get applicationDesc {
    return Intl.message(
      'Adjust application settings',
      name: 'applicationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `Update`
  String get update {
    return Intl.message('Update', name: 'update', desc: '', args: []);
  }

  /// `Add`
  String get add {
    return Intl.message('Add', name: 'add', desc: '', args: []);
  }

  /// `Save`
  String get save {
    return Intl.message('Save', name: 'save', desc: '', args: []);
  }

  /// `Delete`
  String get delete {
    return Intl.message('Delete', name: 'delete', desc: '', args: []);
  }

  /// `seconds`
  String get seconds {
    return Intl.message('seconds', name: 'seconds', desc: '', args: []);
  }

  /// `QR code`
  String get qrcode {
    return Intl.message('QR code', name: 'qrcode', desc: '', args: []);
  }

  /// `Scan a QR code to obtain a profile`
  String get qrcodeDesc {
    return Intl.message(
      'Scan a QR code to obtain a profile',
      name: 'qrcodeDesc',
      desc: '',
      args: [],
    );
  }

  /// `URL`
  String get url {
    return Intl.message('URL', name: 'url', desc: '', args: []);
  }

  /// `Obtain a profile from a URL`
  String get urlDesc {
    return Intl.message(
      'Obtain a profile from a URL',
      name: 'urlDesc',
      desc: '',
      args: [],
    );
  }

  /// `File`
  String get file {
    return Intl.message('File', name: 'file', desc: '', args: []);
  }

  /// `Unknown variable. Choose one of the variables below.`
  String get unknownBackupVariable {
    return Intl.message(
      'Unknown variable. Choose one of the variables below.',
      name: 'unknownBackupVariable',
      desc: '',
      args: [],
    );
  }

  /// `Enter a valid file name without path separators or special characters, within 255 bytes.`
  String get invalidBackupFileName {
    return Intl.message(
      'Enter a valid file name without path separators or special characters, within 255 bytes.',
      name: 'invalidBackupFileName',
      desc: '',
      args: [],
    );
  }

  /// `Select a backup`
  String get selectRemoteBackup {
    return Intl.message(
      'Select a backup',
      name: 'selectRemoteBackup',
      desc: '',
      args: [],
    );
  }

  /// `No remote backups found`
  String get noRemoteBackups {
    return Intl.message(
      'No remote backups found',
      name: 'noRemoteBackups',
      desc: '',
      args: [],
    );
  }

  /// `Browse`
  String get browse {
    return Intl.message('Browse', name: 'browse', desc: '', args: []);
  }

  /// `Parent directory`
  String get parentDirectory {
    return Intl.message(
      'Parent directory',
      name: 'parentDirectory',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `No subdirectories`
  String get noDirectories {
    return Intl.message(
      'No subdirectories',
      name: 'noDirectories',
      desc: '',
      args: [],
    );
  }

  /// `Directory`
  String get davDirectory {
    return Intl.message('Directory', name: 'davDirectory', desc: '', args: []);
  }

  /// `Enter a valid directory without . or .. segments, backslashes, or special characters.`
  String get invalidDavDirectory {
    return Intl.message(
      'Enter a valid directory without . or .. segments, backslashes, or special characters.',
      name: 'invalidDavDirectory',
      desc: '',
      args: [],
    );
  }

  /// `Text replacement:`
  String get textReplacement {
    return Intl.message(
      'Text replacement:',
      name: 'textReplacement',
      desc: '',
      args: [],
    );
  }

  /// `Application version`
  String get backupVersionDescription {
    return Intl.message(
      'Application version',
      name: 'backupVersionDescription',
      desc: '',
      args: [],
    );
  }

  /// `Local date (YYYY-MM-DD)`
  String get backupDateDescription {
    return Intl.message(
      'Local date (YYYY-MM-DD)',
      name: 'backupDateDescription',
      desc: '',
      args: [],
    );
  }

  /// `Local time (HHmmss)`
  String get backupTimeDescription {
    return Intl.message(
      'Local time (HHmmss)',
      name: 'backupTimeDescription',
      desc: '',
      args: [],
    );
  }

  /// `Current platform`
  String get backupPlatformDescription {
    return Intl.message(
      'Current platform',
      name: 'backupPlatformDescription',
      desc: '',
      args: [],
    );
  }

  /// `File name`
  String get fileName {
    return Intl.message('File name', name: 'fileName', desc: '', args: []);
  }

  /// `Upload a profile file directly`
  String get fileDesc {
    return Intl.message(
      'Upload a profile file directly',
      name: 'fileDesc',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Please enter the profile name`
  String get profileNameNullValidationDesc {
    return Intl.message(
      'Please enter the profile name',
      name: 'profileNameNullValidationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the profile URL`
  String get profileUrlNullValidationDesc {
    return Intl.message(
      'Please enter the profile URL',
      name: 'profileUrlNullValidationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid profile URL`
  String get profileUrlInvalidValidationDesc {
    return Intl.message(
      'Please enter a valid profile URL',
      name: 'profileUrlInvalidValidationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Auto update`
  String get autoUpdate {
    return Intl.message('Auto update', name: 'autoUpdate', desc: '', args: []);
  }

  /// `Auto-update interval (minutes)`
  String get autoUpdateInterval {
    return Intl.message(
      'Auto-update interval (minutes)',
      name: 'autoUpdateInterval',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the auto-update interval`
  String get profileAutoUpdateIntervalNullValidationDesc {
    return Intl.message(
      'Please enter the auto-update interval',
      name: 'profileAutoUpdateIntervalNullValidationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid interval`
  String get profileAutoUpdateIntervalInvalidValidationDesc {
    return Intl.message(
      'Please enter a valid interval',
      name: 'profileAutoUpdateIntervalInvalidValidationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Theme mode`
  String get themeMode {
    return Intl.message('Theme mode', name: 'themeMode', desc: '', args: []);
  }

  /// `Theme color`
  String get themeColor {
    return Intl.message('Theme color', name: 'themeColor', desc: '', args: []);
  }

  /// `Preview`
  String get preview {
    return Intl.message('Preview', name: 'preview', desc: '', args: []);
  }

  /// `Auto`
  String get auto {
    return Intl.message('Auto', name: 'auto', desc: '', args: []);
  }

  /// `Light`
  String get light {
    return Intl.message('Light', name: 'light', desc: '', args: []);
  }

  /// `Dark`
  String get dark {
    return Intl.message('Dark', name: 'dark', desc: '', args: []);
  }

  /// `Import from URL`
  String get importFromURL {
    return Intl.message(
      'Import from URL',
      name: 'importFromURL',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get submit {
    return Intl.message('Submit', name: 'submit', desc: '', args: []);
  }

  /// `Do you want to create a profile from {url}?`
  String createProfileFromUrlTip(Object url) {
    return Intl.message(
      'Do you want to create a profile from $url?',
      name: 'createProfileFromUrlTip',
      desc: '',
      args: [url],
    );
  }

  /// `New`
  String get newProfile {
    return Intl.message('New', name: 'newProfile', desc: '', args: []);
  }

  /// `Write a profile manually`
  String get newProfileDesc {
    return Intl.message(
      'Write a profile manually',
      name: 'newProfileDesc',
      desc: '',
      args: [],
    );
  }

  /// `Create`
  String get create {
    return Intl.message('Create', name: 'create', desc: '', args: []);
  }

  /// `Please upload a valid QR code`
  String get pleaseUploadValidQrcode {
    return Intl.message(
      'Please upload a valid QR code',
      name: 'pleaseUploadValidQrcode',
      desc: '',
      args: [],
    );
  }

  /// `Blacklist mode`
  String get blacklistMode {
    return Intl.message(
      'Blacklist mode',
      name: 'blacklistMode',
      desc: '',
      args: [],
    );
  }

  /// `Whitelist mode`
  String get whitelistMode {
    return Intl.message(
      'Whitelist mode',
      name: 'whitelistMode',
      desc: '',
      args: [],
    );
  }

  /// `Select all`
  String get selectAll {
    return Intl.message('Select all', name: 'selectAll', desc: '', args: []);
  }

  /// `Deselect all`
  String get cancelSelectAll {
    return Intl.message(
      'Deselect all',
      name: 'cancelSelectAll',
      desc: '',
      args: [],
    );
  }

  /// `App access control`
  String get appAccessControl {
    return Intl.message(
      'App access control',
      name: 'appAccessControl',
      desc: '',
      args: [],
    );
  }

  /// `Only selected apps go through the VPN`
  String get accessControlAllowDesc {
    return Intl.message(
      'Only selected apps go through the VPN',
      name: 'accessControlAllowDesc',
      desc: '',
      args: [],
    );
  }

  /// `Selected apps are excluded from the VPN`
  String get accessControlNotAllowDesc {
    return Intl.message(
      'Selected apps are excluded from the VPN',
      name: 'accessControlNotAllowDesc',
      desc: '',
      args: [],
    );
  }

  /// `App access control is disabled`
  String get accessControlDisabledDesc {
    return Intl.message(
      'App access control is disabled',
      name: 'accessControlDisabledDesc',
      desc: '',
      args: [],
    );
  }

  /// `Selected`
  String get selected {
    return Intl.message('Selected', name: 'selected', desc: '', args: []);
  }

  /// `Port`
  String get port {
    return Intl.message('Port', name: 'port', desc: '', args: []);
  }

  /// `Log level`
  String get logLevel {
    return Intl.message('Log level', name: 'logLevel', desc: '', args: []);
  }

  /// `Show`
  String get show {
    return Intl.message('Show', name: 'show', desc: '', args: []);
  }

  /// `Exit`
  String get exit {
    return Intl.message('Exit', name: 'exit', desc: '', args: []);
  }

  /// `System proxy`
  String get systemProxy {
    return Intl.message(
      'System proxy',
      name: 'systemProxy',
      desc: '',
      args: [],
    );
  }

  /// `Project`
  String get project {
    return Intl.message('Project', name: 'project', desc: '', args: []);
  }

  /// `Core`
  String get core {
    return Intl.message('Core', name: 'core', desc: '', args: []);
  }

  /// `Tab animation`
  String get tabAnimation {
    return Intl.message(
      'Tab animation',
      name: 'tabAnimation',
      desc: '',
      args: [],
    );
  }

  /// `A multi-platform proxy client based on mihomo, simple and easy to use, open-source and ad-free.`
  String get desc {
    return Intl.message(
      'A multi-platform proxy client based on mihomo, simple and easy to use, open-source and ad-free.',
      name: 'desc',
      desc: '',
      args: [],
    );
  }

  /// `Starting VPN...`
  String get startVpn {
    return Intl.message(
      'Starting VPN...',
      name: 'startVpn',
      desc: '',
      args: [],
    );
  }

  /// `Stopping VPN...`
  String get stopVpn {
    return Intl.message('Stopping VPN...', name: 'stopVpn', desc: '', args: []);
  }

  /// `Compatibility mode`
  String get compatible {
    return Intl.message(
      'Compatibility mode',
      name: 'compatible',
      desc: '',
      args: [],
    );
  }

  /// `The current proxy group cannot be selected`
  String get notSelectedTip {
    return Intl.message(
      'The current proxy group cannot be selected',
      name: 'notSelectedTip',
      desc: '',
      args: [],
    );
  }

  /// `Failed to switch proxy; the previous selection has been restored`
  String get changeProxyFailedTip {
    return Intl.message(
      'Failed to switch proxy; the previous selection has been restored',
      name: 'changeProxyFailedTip',
      desc: '',
      args: [],
    );
  }

  /// `Failed to save the change; it has been rolled back`
  String get databaseWriteFailedTip {
    return Intl.message(
      'Failed to save the change; it has been rolled back',
      name: 'databaseWriteFailedTip',
      desc: '',
      args: [],
    );
  }

  /// `Tip`
  String get tip {
    return Intl.message('Tip', name: 'tip', desc: '', args: []);
  }

  /// `Account`
  String get account {
    return Intl.message('Account', name: 'account', desc: '', args: []);
  }

  /// `Backup`
  String get backup {
    return Intl.message('Backup', name: 'backup', desc: '', args: []);
  }

  /// `Backup successful`
  String get backupSuccess {
    return Intl.message(
      'Backup successful',
      name: 'backupSuccess',
      desc: '',
      args: [],
    );
  }

  /// `No info`
  String get noInfo {
    return Intl.message('No info', name: 'noInfo', desc: '', args: []);
  }

  /// `Please bind WebDAV`
  String get pleaseBindWebDAV {
    return Intl.message(
      'Please bind WebDAV',
      name: 'pleaseBindWebDAV',
      desc: '',
      args: [],
    );
  }

  /// `Bind`
  String get bind {
    return Intl.message('Bind', name: 'bind', desc: '', args: []);
  }

  /// `Connectivity: `
  String get connectivity {
    return Intl.message(
      'Connectivity: ',
      name: 'connectivity',
      desc: '',
      args: [],
    );
  }

  /// `WebDAV configuration`
  String get webDAVConfiguration {
    return Intl.message(
      'WebDAV configuration',
      name: 'webDAVConfiguration',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get address {
    return Intl.message('Address', name: 'address', desc: '', args: []);
  }

  /// `WebDAV server address`
  String get addressHelp {
    return Intl.message(
      'WebDAV server address',
      name: 'addressHelp',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid WebDAV address`
  String get addressTip {
    return Intl.message(
      'Please enter a valid WebDAV address',
      name: 'addressTip',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Authentication`
  String get authentication {
    return Intl.message(
      'Authentication',
      name: 'authentication',
      desc: '',
      args: [],
    );
  }

  /// `Require credentials on the local proxy port to keep other local apps from using it`
  String get authenticationDesc {
    return Intl.message(
      'Require credentials on the local proxy port to keep other local apps from using it',
      name: 'authenticationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Not applied while authentication is enabled`
  String get authenticationSystemProxyDesc {
    return Intl.message(
      'Not applied while authentication is enabled',
      name: 'authenticationSystemProxyDesc',
      desc: '',
      args: [],
    );
  }

  /// `Check for updates`
  String get checkUpdate {
    return Intl.message(
      'Check for updates',
      name: 'checkUpdate',
      desc: '',
      args: [],
    );
  }

  /// `New version found`
  String get discoverNewVersion {
    return Intl.message(
      'New version found',
      name: 'discoverNewVersion',
      desc: '',
      args: [],
    );
  }

  /// `The app is already up to date`
  String get checkUpdateError {
    return Intl.message(
      'The app is already up to date',
      name: 'checkUpdateError',
      desc: '',
      args: [],
    );
  }

  /// `Update now`
  String get updateNow {
    return Intl.message('Update now', name: 'updateNow', desc: '', args: []);
  }

  /// `Downloading update`
  String get updateDownloading {
    return Intl.message(
      'Downloading update',
      name: 'updateDownloading',
      desc: '',
      args: [],
    );
  }

  /// `Open in GitHub`
  String get openInGitHub {
    return Intl.message(
      'Open in GitHub',
      name: 'openInGitHub',
      desc: '',
      args: [],
    );
  }

  /// `The downloaded file does not match the published checksum and was discarded.`
  String get updateChecksumMismatch {
    return Intl.message(
      'The downloaded file does not match the published checksum and was discarded.',
      name: 'updateChecksumMismatch',
      desc: '',
      args: [],
    );
  }

  /// `FlClash cannot write to the folder it is installed in. Download the update manually.`
  String get updateNotWritable {
    return Intl.message(
      'FlClash cannot write to the folder it is installed in. Download the update manually.',
      name: 'updateNotWritable',
      desc: '',
      args: [],
    );
  }

  /// `FlClash was not allowed to install apps, so the update was not installed.`
  String get updateInstallPermission {
    return Intl.message(
      'FlClash was not allowed to install apps, so the update was not installed.',
      name: 'updateInstallPermission',
      desc: '',
      args: [],
    );
  }

  /// `The installer could not be started.`
  String get updateInstallFailed {
    return Intl.message(
      'The installer could not be started.',
      name: 'updateInstallFailed',
      desc: '',
      args: [],
    );
  }

  /// `Download`
  String get goDownload {
    return Intl.message('Download', name: 'goDownload', desc: '', args: []);
  }

  /// `Unknown`
  String get unknown {
    return Intl.message('Unknown', name: 'unknown', desc: '', args: []);
  }

  /// `Region`
  String get country {
    return Intl.message('Region', name: 'country', desc: '', args: []);
  }

  /// `Search`
  String get search {
    return Intl.message('Search', name: 'search', desc: '', args: []);
  }

  /// `Allow apps to bypass VPN`
  String get allowBypass {
    return Intl.message(
      'Allow apps to bypass VPN',
      name: 'allowBypass',
      desc: '',
      args: [],
    );
  }

  /// `When enabled, some apps can bypass the VPN`
  String get allowBypassDesc {
    return Intl.message(
      'When enabled, some apps can bypass the VPN',
      name: 'allowBypassDesc',
      desc: '',
      args: [],
    );
  }

  /// `External controller`
  String get externalController {
    return Intl.message(
      'External controller',
      name: 'externalController',
      desc: '',
      args: [],
    );
  }

  /// `Configure external access to the Mihomo core`
  String get externalControllerDesc {
    return Intl.message(
      'Configure external access to the Mihomo core',
      name: 'externalControllerDesc',
      desc: '',
      args: [],
    );
  }

  /// `When enabled, IPv6 traffic can be received`
  String get ipv6Desc {
    return Intl.message(
      'When enabled, IPv6 traffic can be received',
      name: 'ipv6Desc',
      desc: '',
      args: [],
    );
  }

  /// `App`
  String get app {
    return Intl.message('App', name: 'app', desc: '', args: []);
  }

  /// `General`
  String get general {
    return Intl.message('General', name: 'general', desc: '', args: []);
  }

  /// `General settings for the app and core`
  String get generalDesc {
    return Intl.message(
      'General settings for the app and core',
      name: 'generalDesc',
      desc: '',
      args: [],
    );
  }

  /// `Startup and background`
  String get startupAndBackground {
    return Intl.message(
      'Startup and background',
      name: 'startupAndBackground',
      desc: '',
      args: [],
    );
  }

  /// `Set the system HTTP proxy`
  String get systemProxyDesc {
    return Intl.message(
      'Set the system HTTP proxy',
      name: 'systemProxyDesc',
      desc: '',
      args: [],
    );
  }

  /// `User-Agent`
  String get userAgent {
    return Intl.message('User-Agent', name: 'userAgent', desc: '', args: []);
  }

  /// `Unified delay`
  String get unifiedDelay {
    return Intl.message(
      'Unified delay',
      name: 'unifiedDelay',
      desc: '',
      args: [],
    );
  }

  /// `Remove extra delays such as handshakes`
  String get unifiedDelayDesc {
    return Intl.message(
      'Remove extra delays such as handshakes',
      name: 'unifiedDelayDesc',
      desc: '',
      args: [],
    );
  }

  /// `TCP concurrent`
  String get tcpConcurrent {
    return Intl.message(
      'TCP concurrent',
      name: 'tcpConcurrent',
      desc: '',
      args: [],
    );
  }

  /// `Allow concurrent TCP connections`
  String get tcpConcurrentDesc {
    return Intl.message(
      'Allow concurrent TCP connections',
      name: 'tcpConcurrentDesc',
      desc: '',
      args: [],
    );
  }

  /// `Geo low-memory mode`
  String get geodataLoader {
    return Intl.message(
      'Geo low-memory mode',
      name: 'geodataLoader',
      desc: '',
      args: [],
    );
  }

  /// `Use the low-memory Geo loader`
  String get geodataLoaderDesc {
    return Intl.message(
      'Use the low-memory Geo loader',
      name: 'geodataLoaderDesc',
      desc: '',
      args: [],
    );
  }

  /// `Requests`
  String get requests {
    return Intl.message('Requests', name: 'requests', desc: '', args: []);
  }

  /// `Recent requests`
  String get recentRequests {
    return Intl.message(
      'Recent requests',
      name: 'recentRequests',
      desc: '',
      args: [],
    );
  }

  /// `View recent request records`
  String get requestsDesc {
    return Intl.message(
      'View recent request records',
      name: 'requestsDesc',
      desc: '',
      args: [],
    );
  }

  /// `DNS queries`
  String get dnsQueries {
    return Intl.message('DNS queries', name: 'dnsQueries', desc: '', args: []);
  }

  /// `Core DNS resolution records`
  String get dnsQueriesDesc {
    return Intl.message(
      'Core DNS resolution records',
      name: 'dnsQueriesDesc',
      desc: '',
      args: [],
    );
  }

  /// `Query DNS`
  String get queryDns {
    return Intl.message('Query DNS', name: 'queryDns', desc: '', args: []);
  }

  /// `Clear DNS cache`
  String get clearDnsCache {
    return Intl.message(
      'Clear DNS cache',
      name: 'clearDnsCache',
      desc: '',
      args: [],
    );
  }

  /// `DNS cache cleared`
  String get dnsCacheCleared {
    return Intl.message(
      'DNS cache cleared',
      name: 'dnsCacheCleared',
      desc: '',
      args: [],
    );
  }

  /// `Query`
  String get query {
    return Intl.message('Query', name: 'query', desc: '', args: []);
  }

  /// `Manual`
  String get manual {
    return Intl.message('Manual', name: 'manual', desc: '', args: []);
  }

  /// `Initiator`
  String get initiator {
    return Intl.message('Initiator', name: 'initiator', desc: '', args: []);
  }

  /// `Record type`
  String get recordType {
    return Intl.message('Record type', name: 'recordType', desc: '', args: []);
  }

  /// `Response code`
  String get responseCode {
    return Intl.message(
      'Response code',
      name: 'responseCode',
      desc: '',
      args: [],
    );
  }

  /// `Answers`
  String get answers {
    return Intl.message('Answers', name: 'answers', desc: '', args: []);
  }

  /// `Cache`
  String get cache {
    return Intl.message('Cache', name: 'cache', desc: '', args: []);
  }

  /// `Yes`
  String get yes {
    return Intl.message('Yes', name: 'yes', desc: '', args: []);
  }

  /// `No`
  String get no {
    return Intl.message('No', name: 'no', desc: '', args: []);
  }

  /// `Error`
  String get error {
    return Intl.message('Error', name: 'error', desc: '', args: []);
  }

  /// `Proxy`
  String get proxy {
    return Intl.message('Proxy', name: 'proxy', desc: '', args: []);
  }

  /// `Find process`
  String get findProcessMode {
    return Intl.message(
      'Find process',
      name: 'findProcessMode',
      desc: '',
      args: [],
    );
  }

  /// `Init`
  String get init {
    return Intl.message('Init', name: 'init', desc: '', args: []);
  }

  /// `Never expires`
  String get infiniteTime {
    return Intl.message(
      'Never expires',
      name: 'infiniteTime',
      desc: '',
      args: [],
    );
  }

  /// `Connections`
  String get connections {
    return Intl.message('Connections', name: 'connections', desc: '', args: []);
  }

  /// `Inbound`
  String get inbound {
    return Intl.message('Inbound', name: 'inbound', desc: '', args: []);
  }

  /// `View current connection data`
  String get connectionsDesc {
    return Intl.message(
      'View current connection data',
      name: 'connectionsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Intranet IP`
  String get intranetIP {
    return Intl.message('Intranet IP', name: 'intranetIP', desc: '', args: []);
  }

  /// `View`
  String get view {
    return Intl.message('View', name: 'view', desc: '', args: []);
  }

  /// `Cut`
  String get cut {
    return Intl.message('Cut', name: 'cut', desc: '', args: []);
  }

  /// `Copy`
  String get copy {
    return Intl.message('Copy', name: 'copy', desc: '', args: []);
  }

  /// `Ascending`
  String get ascending {
    return Intl.message('Ascending', name: 'ascending', desc: '', args: []);
  }

  /// `Descending`
  String get descending {
    return Intl.message('Descending', name: 'descending', desc: '', args: []);
  }

  /// `Hide`
  String get hide {
    return Intl.message('Hide', name: 'hide', desc: '', args: []);
  }

  /// `Paste`
  String get paste {
    return Intl.message('Paste', name: 'paste', desc: '', args: []);
  }

  /// `Test URL`
  String get testUrl {
    return Intl.message('Test URL', name: 'testUrl', desc: '', args: []);
  }

  /// `Sync`
  String get sync {
    return Intl.message('Sync', name: 'sync', desc: '', args: []);
  }

  /// `Hide from recent tasks`
  String get exclude {
    return Intl.message(
      'Hide from recent tasks',
      name: 'exclude',
      desc: '',
      args: [],
    );
  }

  /// `Hide the app from recent tasks while it is in the background`
  String get excludeDesc {
    return Intl.message(
      'Hide the app from recent tasks while it is in the background',
      name: 'excludeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Collapse Quick Settings panel`
  String get collapseQuickSettingsPanel {
    return Intl.message(
      'Collapse Quick Settings panel',
      name: 'collapseQuickSettingsPanel',
      desc: '',
      args: [],
    );
  }

  /// `Collapse after tapping the tile`
  String get collapseQuickSettingsPanelDesc {
    return Intl.message(
      'Collapse after tapping the tile',
      name: 'collapseQuickSettingsPanelDesc',
      desc: '',
      args: [],
    );
  }

  /// `Show current profile name`
  String get showQuickSettingsProfileName {
    return Intl.message(
      'Show current profile name',
      name: 'showQuickSettingsProfileName',
      desc: '',
      args: [],
    );
  }

  /// `Show profile name on the quick toggle when connected`
  String get showQuickSettingsProfileNameDesc {
    return Intl.message(
      'Show profile name on the quick toggle when connected',
      name: 'showQuickSettingsProfileNameDesc',
      desc: '',
      args: [],
    );
  }

  /// `Expand`
  String get expand {
    return Intl.message('Expand', name: 'expand', desc: '', args: []);
  }

  /// `Compact`
  String get shrink {
    return Intl.message('Compact', name: 'shrink', desc: '', args: []);
  }

  /// `Minimal`
  String get min {
    return Intl.message('Minimal', name: 'min', desc: '', args: []);
  }

  /// `Tab`
  String get tab {
    return Intl.message('Tab', name: 'tab', desc: '', args: []);
  }

  /// `List`
  String get list {
    return Intl.message('List', name: 'list', desc: '', args: []);
  }

  /// `Delay`
  String get delay {
    return Intl.message('Delay', name: 'delay', desc: '', args: []);
  }

  /// `Style`
  String get style {
    return Intl.message('Style', name: 'style', desc: '', args: []);
  }

  /// `Size`
  String get size {
    return Intl.message('Size', name: 'size', desc: '', args: []);
  }

  /// `Sort`
  String get sort {
    return Intl.message('Sort', name: 'sort', desc: '', args: []);
  }

  /// `Columns`
  String get columns {
    return Intl.message('Columns', name: 'columns', desc: '', args: []);
  }

  /// `Proxy group`
  String get proxyGroup {
    return Intl.message('Proxy group', name: 'proxyGroup', desc: '', args: []);
  }

  /// `Go`
  String get go {
    return Intl.message('Go', name: 'go', desc: '', args: []);
  }

  /// `External link`
  String get externalLink {
    return Intl.message(
      'External link',
      name: 'externalLink',
      desc: '',
      args: [],
    );
  }

  /// `Auto close connections`
  String get autoCloseConnections {
    return Intl.message(
      'Auto close connections',
      name: 'autoCloseConnections',
      desc: '',
      args: [],
    );
  }

  /// `Close connections automatically after switching nodes`
  String get autoCloseConnectionsDesc {
    return Intl.message(
      'Close connections automatically after switching nodes',
      name: 'autoCloseConnectionsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Only count proxy traffic`
  String get onlyStatisticsProxy {
    return Intl.message(
      'Only count proxy traffic',
      name: 'onlyStatisticsProxy',
      desc: '',
      args: [],
    );
  }

  /// `When enabled, only proxy traffic is counted`
  String get onlyStatisticsProxyDesc {
    return Intl.message(
      'When enabled, only proxy traffic is counted',
      name: 'onlyStatisticsProxyDesc',
      desc: '',
      args: [],
    );
  }

  /// `Stop button in notification`
  String get showNotificationStopAction {
    return Intl.message(
      'Stop button in notification',
      name: 'showNotificationStopAction',
      desc: '',
      args: [],
    );
  }

  /// `Show a stop button on the persistent notification. Turn it off if your system keeps the notification expanded because of it`
  String get showNotificationStopActionDesc {
    return Intl.message(
      'Show a stop button on the persistent notification. Turn it off if your system keeps the notification expanded because of it',
      name: 'showNotificationStopActionDesc',
      desc: '',
      args: [],
    );
  }

  /// `Pure black mode`
  String get pureBlackMode {
    return Intl.message(
      'Pure black mode',
      name: 'pureBlackMode',
      desc: '',
      args: [],
    );
  }

  /// `TCP keep-alive interval`
  String get keepAliveIntervalDesc {
    return Intl.message(
      'TCP keep-alive interval',
      name: 'keepAliveIntervalDesc',
      desc: '',
      args: [],
    );
  }

  /// ` entries`
  String get entries {
    return Intl.message(' entries', name: 'entries', desc: '', args: []);
  }

  /// `Local`
  String get local {
    return Intl.message('Local', name: 'local', desc: '', args: []);
  }

  /// `Remote`
  String get remote {
    return Intl.message('Remote', name: 'remote', desc: '', args: []);
  }

  /// `Back up data to WebDAV`
  String get remoteBackupDesc {
    return Intl.message(
      'Back up data to WebDAV',
      name: 'remoteBackupDesc',
      desc: '',
      args: [],
    );
  }

  /// `Back up data locally`
  String get localBackupDesc {
    return Intl.message(
      'Back up data locally',
      name: 'localBackupDesc',
      desc: '',
      args: [],
    );
  }

  /// `Mode`
  String get mode {
    return Intl.message('Mode', name: 'mode', desc: '', args: []);
  }

  /// `Time`
  String get time {
    return Intl.message('Time', name: 'time', desc: '', args: []);
  }

  /// `Source`
  String get source {
    return Intl.message('Source', name: 'source', desc: '', args: []);
  }

  /// `Action`
  String get action {
    return Intl.message('Action', name: 'action', desc: '', args: []);
  }

  /// `Smart selection`
  String get intelligentSelected {
    return Intl.message(
      'Smart selection',
      name: 'intelligentSelected',
      desc: '',
      args: [],
    );
  }

  /// `Import from clipboard`
  String get clipboardImport {
    return Intl.message(
      'Import from clipboard',
      name: 'clipboardImport',
      desc: '',
      args: [],
    );
  }

  /// `Export to clipboard`
  String get clipboardExport {
    return Intl.message(
      'Export to clipboard',
      name: 'clipboardExport',
      desc: '',
      args: [],
    );
  }

  /// `Layout`
  String get layout {
    return Intl.message('Layout', name: 'layout', desc: '', args: []);
  }

  /// `Tight`
  String get tight {
    return Intl.message('Tight', name: 'tight', desc: '', args: []);
  }

  /// `Standard`
  String get standard {
    return Intl.message('Standard', name: 'standard', desc: '', args: []);
  }

  /// `Loose`
  String get loose {
    return Intl.message('Loose', name: 'loose', desc: '', args: []);
  }

  /// `Sort profiles`
  String get profilesSort {
    return Intl.message(
      'Sort profiles',
      name: 'profilesSort',
      desc: '',
      args: [],
    );
  }

  /// `Start`
  String get start {
    return Intl.message('Start', name: 'start', desc: '', args: []);
  }

  /// `Stop`
  String get stop {
    return Intl.message('Stop', name: 'stop', desc: '', args: []);
  }

  /// `Update DNS-related settings`
  String get dnsDesc {
    return Intl.message(
      'Update DNS-related settings',
      name: 'dnsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Key`
  String get key {
    return Intl.message('Key', name: 'key', desc: '', args: []);
  }

  /// `Value`
  String get value {
    return Intl.message('Value', name: 'value', desc: '', args: []);
  }

  /// `Append hosts`
  String get hostsDesc {
    return Intl.message('Append hosts', name: 'hostsDesc', desc: '', args: []);
  }

  /// `Changes take effect after restarting the VPN`
  String get vpnTip {
    return Intl.message(
      'Changes take effect after restarting the VPN',
      name: 'vpnTip',
      desc: '',
      args: [],
    );
  }

  /// `Route all system traffic through VpnService automatically`
  String get vpnEnableDesc {
    return Intl.message(
      'Route all system traffic through VpnService automatically',
      name: 'vpnEnableDesc',
      desc: '',
      args: [],
    );
  }

  /// `Options`
  String get options {
    return Intl.message('Options', name: 'options', desc: '', args: []);
  }

  /// `Loopback unlock tool`
  String get loopback {
    return Intl.message(
      'Loopback unlock tool',
      name: 'loopback',
      desc: '',
      args: [],
    );
  }

  /// `Used for UWP loopback exemption`
  String get loopbackDesc {
    return Intl.message(
      'Used for UWP loopback exemption',
      name: 'loopbackDesc',
      desc: '',
      args: [],
    );
  }

  /// `External resources`
  String get providers {
    return Intl.message(
      'External resources',
      name: 'providers',
      desc: '',
      args: [],
    );
  }

  /// `Proxy providers`
  String get proxyProviders {
    return Intl.message(
      'Proxy providers',
      name: 'proxyProviders',
      desc: '',
      args: [],
    );
  }

  /// `Subscription info`
  String get subscriptionInfo {
    return Intl.message(
      'Subscription info',
      name: 'subscriptionInfo',
      desc: '',
      args: [],
    );
  }

  /// `Override DNS`
  String get overrideDns {
    return Intl.message(
      'Override DNS',
      name: 'overrideDns',
      desc: '',
      args: [],
    );
  }

  /// `When enabled, the DNS options in the profile are overridden`
  String get overrideDnsDesc {
    return Intl.message(
      'When enabled, the DNS options in the profile are overridden',
      name: 'overrideDnsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Override NTP`
  String get overrideNtp {
    return Intl.message(
      'Override NTP',
      name: 'overrideNtp',
      desc: '',
      args: [],
    );
  }

  /// `When enabled, the NTP options in the profile are overridden`
  String get overrideNtpDesc {
    return Intl.message(
      'When enabled, the NTP options in the profile are overridden',
      name: 'overrideNtpDesc',
      desc: '',
      args: [],
    );
  }

  /// `Update NTP-related settings`
  String get ntpDesc {
    return Intl.message(
      'Update NTP-related settings',
      name: 'ntpDesc',
      desc: '',
      args: [],
    );
  }

  /// `Take the time from an NTP server instead of the system clock`
  String get ntpStatusDesc {
    return Intl.message(
      'Take the time from an NTP server instead of the system clock',
      name: 'ntpStatusDesc',
      desc: '',
      args: [],
    );
  }

  /// `Sync interval (minutes)`
  String get ntpInterval {
    return Intl.message(
      'Sync interval (minutes)',
      name: 'ntpInterval',
      desc: '',
      args: [],
    );
  }

  /// `Server`
  String get server {
    return Intl.message('Server', name: 'server', desc: '', args: []);
  }

  /// `Dialer proxy`
  String get dialerProxy {
    return Intl.message(
      'Dialer proxy',
      name: 'dialerProxy',
      desc: '',
      args: [],
    );
  }

  /// `The outbound used to reach the NTP server`
  String get dialerProxyDesc {
    return Intl.message(
      'The outbound used to reach the NTP server',
      name: 'dialerProxyDesc',
      desc: '',
      args: [],
    );
  }

  /// `Write to system`
  String get writeToSystem {
    return Intl.message(
      'Write to system',
      name: 'writeToSystem',
      desc: '',
      args: [],
    );
  }

  /// `Also set the system clock`
  String get writeToSystemDesc {
    return Intl.message(
      'Also set the system clock',
      name: 'writeToSystemDesc',
      desc: '',
      args: [],
    );
  }

  /// `Sniffer`
  String get sniffer {
    return Intl.message('Sniffer', name: 'sniffer', desc: '', args: []);
  }

  /// `Override sniffer`
  String get overrideSniffer {
    return Intl.message(
      'Override sniffer',
      name: 'overrideSniffer',
      desc: '',
      args: [],
    );
  }

  /// `When enabled, the sniffer options in the profile are overridden`
  String get overrideSnifferDesc {
    return Intl.message(
      'When enabled, the sniffer options in the profile are overridden',
      name: 'overrideSnifferDesc',
      desc: '',
      args: [],
    );
  }

  /// `Update domain sniffing settings`
  String get snifferDesc {
    return Intl.message(
      'Update domain sniffing settings',
      name: 'snifferDesc',
      desc: '',
      args: [],
    );
  }

  /// `Read the domain from HTTP, TLS and QUIC traffic`
  String get snifferStatusDesc {
    return Intl.message(
      'Read the domain from HTTP, TLS and QUIC traffic',
      name: 'snifferStatusDesc',
      desc: '',
      args: [],
    );
  }

  /// `Override destination`
  String get overrideDestination {
    return Intl.message(
      'Override destination',
      name: 'overrideDestination',
      desc: '',
      args: [],
    );
  }

  /// `Connect to the sniffed domain instead of the original address`
  String get overrideDestinationDesc {
    return Intl.message(
      'Connect to the sniffed domain instead of the original address',
      name: 'overrideDestinationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Force DNS mapping`
  String get forceDnsMapping {
    return Intl.message(
      'Force DNS mapping',
      name: 'forceDnsMapping',
      desc: '',
      args: [],
    );
  }

  /// `Also sniff connections whose domain came from DNS mapping`
  String get forceDnsMappingDesc {
    return Intl.message(
      'Also sniff connections whose domain came from DNS mapping',
      name: 'forceDnsMappingDesc',
      desc: '',
      args: [],
    );
  }

  /// `Parse pure IP`
  String get parsePureIp {
    return Intl.message(
      'Parse pure IP',
      name: 'parsePureIp',
      desc: '',
      args: [],
    );
  }

  /// `Sniff connections made to a bare IP address`
  String get parsePureIpDesc {
    return Intl.message(
      'Sniff connections made to a bare IP address',
      name: 'parsePureIpDesc',
      desc: '',
      args: [],
    );
  }

  /// `Protocols`
  String get sniffProtocols {
    return Intl.message(
      'Protocols',
      name: 'sniffProtocols',
      desc: '',
      args: [],
    );
  }

  /// `Ports`
  String get sniffPorts {
    return Intl.message('Ports', name: 'sniffPorts', desc: '', args: []);
  }

  /// `Ports or ranges such as 8080-8880; empty sniffs every port`
  String get sniffPortsDesc {
    return Intl.message(
      'Ports or ranges such as 8080-8880; empty sniffs every port',
      name: 'sniffPortsDesc',
      desc: '',
      args: [],
    );
  }

  /// `All ports`
  String get allPorts {
    return Intl.message('All ports', name: 'allPorts', desc: '', args: []);
  }

  /// `Follow global`
  String get followGlobal {
    return Intl.message(
      'Follow global',
      name: 'followGlobal',
      desc: '',
      args: [],
    );
  }

  /// `Enabled`
  String get enabledText {
    return Intl.message('Enabled', name: 'enabledText', desc: '', args: []);
  }

  /// `Disabled`
  String get disabledText {
    return Intl.message('Disabled', name: 'disabledText', desc: '', args: []);
  }

  /// `Exceptions`
  String get sniffExceptions {
    return Intl.message(
      'Exceptions',
      name: 'sniffExceptions',
      desc: '',
      args: [],
    );
  }

  /// `Force sniff domains`
  String get forceDomain {
    return Intl.message(
      'Force sniff domains',
      name: 'forceDomain',
      desc: '',
      args: [],
    );
  }

  /// `Always sniff these domains`
  String get forceDomainDesc {
    return Intl.message(
      'Always sniff these domains',
      name: 'forceDomainDesc',
      desc: '',
      args: [],
    );
  }

  /// `Skip domains`
  String get skipDomain {
    return Intl.message('Skip domains', name: 'skipDomain', desc: '', args: []);
  }

  /// `Never sniff these domains`
  String get skipDomainDesc {
    return Intl.message(
      'Never sniff these domains',
      name: 'skipDomainDesc',
      desc: '',
      args: [],
    );
  }

  /// `Skip source addresses`
  String get skipSrcAddress {
    return Intl.message(
      'Skip source addresses',
      name: 'skipSrcAddress',
      desc: '',
      args: [],
    );
  }

  /// `Do not sniff connections from these IP ranges`
  String get skipSrcAddressDesc {
    return Intl.message(
      'Do not sniff connections from these IP ranges',
      name: 'skipSrcAddressDesc',
      desc: '',
      args: [],
    );
  }

  /// `Skip destination addresses`
  String get skipDstAddress {
    return Intl.message(
      'Skip destination addresses',
      name: 'skipDstAddress',
      desc: '',
      args: [],
    );
  }

  /// `Do not sniff connections to these IP ranges`
  String get skipDstAddressDesc {
    return Intl.message(
      'Do not sniff connections to these IP ranges',
      name: 'skipDstAddressDesc',
      desc: '',
      args: [],
    );
  }

  /// `Status`
  String get status {
    return Intl.message('Status', name: 'status', desc: '', args: []);
  }

  /// `When disabled, the system DNS is used`
  String get statusDesc {
    return Intl.message(
      'When disabled, the system DNS is used',
      name: 'statusDesc',
      desc: '',
      args: [],
    );
  }

  /// `Prefer HTTP/3 for DoH`
  String get preferH3Desc {
    return Intl.message(
      'Prefer HTTP/3 for DoH',
      name: 'preferH3Desc',
      desc: '',
      args: [],
    );
  }

  /// `Respect rules`
  String get respectRules {
    return Intl.message(
      'Respect rules',
      name: 'respectRules',
      desc: '',
      args: [],
    );
  }

  /// `DNS connections follow rules; proxy-server-nameserver must be configured`
  String get respectRulesDesc {
    return Intl.message(
      'DNS connections follow rules; proxy-server-nameserver must be configured',
      name: 'respectRulesDesc',
      desc: '',
      args: [],
    );
  }

  /// `DNS mode`
  String get dnsMode {
    return Intl.message('DNS mode', name: 'dnsMode', desc: '', args: []);
  }

  /// `Fake-IP range`
  String get fakeipRange {
    return Intl.message(
      'Fake-IP range',
      name: 'fakeipRange',
      desc: '',
      args: [],
    );
  }

  /// `Fake-IP filter`
  String get fakeipFilter {
    return Intl.message(
      'Fake-IP filter',
      name: 'fakeipFilter',
      desc: '',
      args: [],
    );
  }

  /// `Default nameserver`
  String get defaultNameserver {
    return Intl.message(
      'Default nameserver',
      name: 'defaultNameserver',
      desc: '',
      args: [],
    );
  }

  /// `Used to resolve DNS servers`
  String get defaultNameserverDesc {
    return Intl.message(
      'Used to resolve DNS servers',
      name: 'defaultNameserverDesc',
      desc: '',
      args: [],
    );
  }

  /// `Nameserver`
  String get nameserver {
    return Intl.message('Nameserver', name: 'nameserver', desc: '', args: []);
  }

  /// `Used to resolve domains`
  String get nameserverDesc {
    return Intl.message(
      'Used to resolve domains',
      name: 'nameserverDesc',
      desc: '',
      args: [],
    );
  }

  /// `Use hosts`
  String get useHosts {
    return Intl.message('Use hosts', name: 'useHosts', desc: '', args: []);
  }

  /// `Use system hosts`
  String get useSystemHosts {
    return Intl.message(
      'Use system hosts',
      name: 'useSystemHosts',
      desc: '',
      args: [],
    );
  }

  /// `Nameserver policy`
  String get nameserverPolicy {
    return Intl.message(
      'Nameserver policy',
      name: 'nameserverPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Assigns specific DNS servers to matching domains, geosite categories, or rule sets`
  String get nameserverPolicyDesc {
    return Intl.message(
      'Assigns specific DNS servers to matching domains, geosite categories, or rule sets',
      name: 'nameserverPolicyDesc',
      desc: '',
      args: [],
    );
  }

  /// `Proxy nameserver`
  String get proxyNameserver {
    return Intl.message(
      'Proxy nameserver',
      name: 'proxyNameserver',
      desc: '',
      args: [],
    );
  }

  /// `Used to resolve proxy node domains`
  String get proxyNameserverDesc {
    return Intl.message(
      'Used to resolve proxy node domains',
      name: 'proxyNameserverDesc',
      desc: '',
      args: [],
    );
  }

  /// `Fallback`
  String get fallback {
    return Intl.message('Fallback', name: 'fallback', desc: '', args: []);
  }

  /// `Usually an overseas DNS`
  String get fallbackDesc {
    return Intl.message(
      'Usually an overseas DNS',
      name: 'fallbackDesc',
      desc: '',
      args: [],
    );
  }

  /// `Fallback filter`
  String get fallbackFilter {
    return Intl.message(
      'Fallback filter',
      name: 'fallbackFilter',
      desc: '',
      args: [],
    );
  }

  /// `GeoIP code`
  String get geoipCode {
    return Intl.message('GeoIP code', name: 'geoipCode', desc: '', args: []);
  }

  /// `IP CIDR`
  String get ipcidr {
    return Intl.message('IP CIDR', name: 'ipcidr', desc: '', args: []);
  }

  /// `Domain`
  String get domain {
    return Intl.message('Domain', name: 'domain', desc: '', args: []);
  }

  /// `Reset`
  String get reset {
    return Intl.message('Reset', name: 'reset', desc: '', args: []);
  }

  /// `Show/Hide`
  String get actionView {
    return Intl.message('Show/Hide', name: 'actionView', desc: '', args: []);
  }

  /// `Start/Stop`
  String get actionStart {
    return Intl.message('Start/Stop', name: 'actionStart', desc: '', args: []);
  }

  /// `Switch mode`
  String get actionMode {
    return Intl.message('Switch mode', name: 'actionMode', desc: '', args: []);
  }

  /// `System proxy`
  String get actionProxy {
    return Intl.message(
      'System proxy',
      name: 'actionProxy',
      desc: '',
      args: [],
    );
  }

  /// `TUN`
  String get actionTun {
    return Intl.message('TUN', name: 'actionTun', desc: '', args: []);
  }

  /// `Rule mode`
  String get actionRuleMode {
    return Intl.message(
      'Rule mode',
      name: 'actionRuleMode',
      desc: '',
      args: [],
    );
  }

  /// `Global mode`
  String get actionGlobalMode {
    return Intl.message(
      'Global mode',
      name: 'actionGlobalMode',
      desc: '',
      args: [],
    );
  }

  /// `Direct mode`
  String get actionDirectMode {
    return Intl.message(
      'Direct mode',
      name: 'actionDirectMode',
      desc: '',
      args: [],
    );
  }

  /// `Copy environment variables`
  String get copyEnvVar {
    return Intl.message(
      'Copy environment variables',
      name: 'copyEnvVar',
      desc: '',
      args: [],
    );
  }

  /// `Disclaimer`
  String get disclaimer {
    return Intl.message('Disclaimer', name: 'disclaimer', desc: '', args: []);
  }

  /// `This software is intended only for non-commercial uses such as learning and research. Using it for any commercial purpose is strictly prohibited; any commercial activity is unrelated to this software.`
  String get disclaimerDesc {
    return Intl.message(
      'This software is intended only for non-commercial uses such as learning and research. Using it for any commercial purpose is strictly prohibited; any commercial activity is unrelated to this software.',
      name: 'disclaimerDesc',
      desc: '',
      args: [],
    );
  }

  /// `Agree`
  String get agree {
    return Intl.message('Agree', name: 'agree', desc: '', args: []);
  }

  /// `Hotkey management`
  String get hotkeyManagement {
    return Intl.message(
      'Hotkey management',
      name: 'hotkeyManagement',
      desc: '',
      args: [],
    );
  }

  /// `Control the app with the keyboard`
  String get hotkeyManagementDesc {
    return Intl.message(
      'Control the app with the keyboard',
      name: 'hotkeyManagementDesc',
      desc: '',
      args: [],
    );
  }

  /// `Please press a key`
  String get pressKeyboard {
    return Intl.message(
      'Please press a key',
      name: 'pressKeyboard',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid hotkey`
  String get inputCorrectHotkey {
    return Intl.message(
      'Please enter a valid hotkey',
      name: 'inputCorrectHotkey',
      desc: '',
      args: [],
    );
  }

  /// `Hotkey conflict`
  String get hotkeyConflict {
    return Intl.message(
      'Hotkey conflict',
      name: 'hotkeyConflict',
      desc: '',
      args: [],
    );
  }

  /// `Global hotkeys work even while the window is hidden. Tap an action to record its key combination.`
  String get hotkeyDesc {
    return Intl.message(
      'Global hotkeys work even while the window is hidden. Tap an action to record its key combination.',
      name: 'hotkeyDesc',
      desc: '',
      args: [],
    );
  }

  /// `Not registered, it may be taken by another app`
  String get hotkeyUnavailable {
    return Intl.message(
      'Not registered, it may be taken by another app',
      name: 'hotkeyUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Not set`
  String get hotkeyNotSet {
    return Intl.message('Not set', name: 'hotkeyNotSet', desc: '', args: []);
  }

  /// `Include at least one of {modifiers}`
  String hotkeyNeedsModifier(Object modifiers) {
    return Intl.message(
      'Include at least one of $modifiers',
      name: 'hotkeyNeedsModifier',
      desc: '',
      args: [modifiers],
    );
  }

  /// `Already used by "{action}". Saving moves it here.`
  String hotkeyConflictWith(Object action) {
    return Intl.message(
      'Already used by "$action". Saving moves it here.',
      name: 'hotkeyConflictWith',
      desc: '',
      args: [action],
    );
  }

  /// `Remove`
  String get remove {
    return Intl.message('Remove', name: 'remove', desc: '', args: []);
  }

  /// `No hotkeys yet`
  String get noHotKey {
    return Intl.message('No hotkeys yet', name: 'noHotKey', desc: '', args: []);
  }

  /// `No network`
  String get noNetwork {
    return Intl.message('No network', name: 'noNetwork', desc: '', args: []);
  }

  /// `Allow IPv6 inbound`
  String get ipv6InboundDesc {
    return Intl.message(
      'Allow IPv6 inbound',
      name: 'ipv6InboundDesc',
      desc: '',
      args: [],
    );
  }

  /// `Export logs`
  String get exportLogs {
    return Intl.message('Export logs', name: 'exportLogs', desc: '', args: []);
  }

  /// `Export successful`
  String get exportSuccess {
    return Intl.message(
      'Export successful',
      name: 'exportSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Icon style`
  String get iconStyle {
    return Intl.message('Icon style', name: 'iconStyle', desc: '', args: []);
  }

  /// `Icon only`
  String get onlyIcon {
    return Intl.message('Icon only', name: 'onlyIcon', desc: '', args: []);
  }

  /// `Stack mode`
  String get stackMode {
    return Intl.message('Stack mode', name: 'stackMode', desc: '', args: []);
  }

  /// `Congestion control`
  String get congestionController {
    return Intl.message(
      'Congestion control',
      name: 'congestionController',
      desc: '',
      args: [],
    );
  }

  /// `Network`
  String get network {
    return Intl.message('Network', name: 'network', desc: '', args: []);
  }

  /// `Adjust network-related settings`
  String get networkDesc {
    return Intl.message(
      'Adjust network-related settings',
      name: 'networkDesc',
      desc: '',
      args: [],
    );
  }

  /// `Bypass domains`
  String get bypassDomain {
    return Intl.message(
      'Bypass domains',
      name: 'bypassDomain',
      desc: '',
      args: [],
    );
  }

  /// `Only takes effect while the system proxy is enabled`
  String get bypassDomainDesc {
    return Intl.message(
      'Only takes effect while the system proxy is enabled',
      name: 'bypassDomainDesc',
      desc: '',
      args: [],
    );
  }

  /// `Windows only: host names without a dot`
  String get bypassLocalWindowsOnly {
    return Intl.message(
      'Windows only: host names without a dot',
      name: 'bypassLocalWindowsOnly',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to reset?`
  String get resetTip {
    return Intl.message(
      'Are you sure you want to reset?',
      name: 'resetTip',
      desc: '',
      args: [],
    );
  }

  /// `Icon`
  String get icon {
    return Intl.message('Icon', name: 'icon', desc: '', args: []);
  }

  /// `No data`
  String get noData {
    return Intl.message('No data', name: 'noData', desc: '', args: []);
  }

  /// `Font family`
  String get fontFamily {
    return Intl.message('Font family', name: 'fontFamily', desc: '', args: []);
  }

  /// `Toggle`
  String get toggle {
    return Intl.message('Toggle', name: 'toggle', desc: '', args: []);
  }

  /// `System`
  String get system {
    return Intl.message('System', name: 'system', desc: '', args: []);
  }

  /// `Route mode`
  String get routeMode {
    return Intl.message('Route mode', name: 'routeMode', desc: '', args: []);
  }

  /// `Bypass private addresses`
  String get routeModeBypassPrivate {
    return Intl.message(
      'Bypass private addresses',
      name: 'routeModeBypassPrivate',
      desc: '',
      args: [],
    );
  }

  /// `Use config`
  String get routeModeConfig {
    return Intl.message(
      'Use config',
      name: 'routeModeConfig',
      desc: '',
      args: [],
    );
  }

  /// `Route addresses`
  String get routeAddress {
    return Intl.message(
      'Route addresses',
      name: 'routeAddress',
      desc: '',
      args: [],
    );
  }

  /// `Configure the listened route addresses`
  String get routeAddressDesc {
    return Intl.message(
      'Configure the listened route addresses',
      name: 'routeAddressDesc',
      desc: '',
      args: [],
    );
  }

  /// `Outbound interface`
  String get interfaceNameMode {
    return Intl.message(
      'Outbound interface',
      name: 'interfaceNameMode',
      desc: '',
      args: [],
    );
  }

  /// `Interface name`
  String get interfaceName {
    return Intl.message(
      'Interface name',
      name: 'interfaceName',
      desc: '',
      args: [],
    );
  }

  /// `Network interface used for outbound connections`
  String get interfaceNameDesc {
    return Intl.message(
      'Network interface used for outbound connections',
      name: 'interfaceNameDesc',
      desc: '',
      args: [],
    );
  }

  /// `Memory info`
  String get memoryInfo {
    return Intl.message('Memory info', name: 'memoryInfo', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `The file has been modified. Save the changes?`
  String get fileIsUpdate {
    return Intl.message(
      'The file has been modified. Save the changes?',
      name: 'fileIsUpdate',
      desc: '',
      args: [],
    );
  }

  /// `The profile has been modified. Turn off auto update?`
  String get profileHasUpdate {
    return Intl.message(
      'The profile has been modified. Turn off auto update?',
      name: 'profileHasUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Cache the changes?`
  String get hasCacheChange {
    return Intl.message(
      'Cache the changes?',
      name: 'hasCacheChange',
      desc: '',
      args: [],
    );
  }

  /// `Copied successfully`
  String get copySuccess {
    return Intl.message(
      'Copied successfully',
      name: 'copySuccess',
      desc: '',
      args: [],
    );
  }

  /// `Copy link`
  String get copyLink {
    return Intl.message('Copy link', name: 'copyLink', desc: '', args: []);
  }

  /// `Export file`
  String get exportFile {
    return Intl.message('Export file', name: 'exportFile', desc: '', args: []);
  }

  /// `The cache is corrupted. Clear it?`
  String get cacheCorrupt {
    return Intl.message(
      'The cache is corrupted. Clear it?',
      name: 'cacheCorrupt',
      desc: '',
      args: [],
    );
  }

  /// `Relies on a third-party API; for reference only`
  String get detectionTip {
    return Intl.message(
      'Relies on a third-party API; for reference only',
      name: 'detectionTip',
      desc: '',
      args: [],
    );
  }

  /// `Listen`
  String get listen {
    return Intl.message('Listen', name: 'listen', desc: '', args: []);
  }

  /// `Undo`
  String get undo {
    return Intl.message('Undo', name: 'undo', desc: '', args: []);
  }

  /// `Redo`
  String get redo {
    return Intl.message('Redo', name: 'redo', desc: '', args: []);
  }

  /// `Word wrap`
  String get lineWrap {
    return Intl.message('Word wrap', name: 'lineWrap', desc: '', args: []);
  }

  /// `Replace`
  String get replace {
    return Intl.message('Replace', name: 'replace', desc: '', args: []);
  }

  /// `Replace all`
  String get replaceAll {
    return Intl.message('Replace all', name: 'replaceAll', desc: '', args: []);
  }

  /// `Could not write to the clipboard`
  String get clipboardWriteFailed {
    return Intl.message(
      'Could not write to the clipboard',
      name: 'clipboardWriteFailed',
      desc: '',
      args: [],
    );
  }

  /// `Editor unavailable`
  String get editorUnavailable {
    return Intl.message(
      'Editor unavailable',
      name: 'editorUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Size`
  String get fontSize {
    return Intl.message('Size', name: 'fontSize', desc: '', args: []);
  }

  /// `Line spacing`
  String get lineHeight {
    return Intl.message('Line spacing', name: 'lineHeight', desc: '', args: []);
  }

  /// `Small`
  String get small {
    return Intl.message('Small', name: 'small', desc: '', args: []);
  }

  /// `Large`
  String get large {
    return Intl.message('Large', name: 'large', desc: '', args: []);
  }

  /// `Extra large`
  String get extraLarge {
    return Intl.message('Extra large', name: 'extraLarge', desc: '', args: []);
  }

  /// `None`
  String get none {
    return Intl.message('None', name: 'none', desc: '', args: []);
  }

  /// `Basic configuration`
  String get basicConfig {
    return Intl.message(
      'Basic configuration',
      name: 'basicConfig',
      desc: '',
      args: [],
    );
  }

  /// `Modify the basic configuration globally`
  String get basicConfigDesc {
    return Intl.message(
      'Modify the basic configuration globally',
      name: 'basicConfigDesc',
      desc: '',
      args: [],
    );
  }

  /// `Advanced configuration`
  String get advancedConfig {
    return Intl.message(
      'Advanced configuration',
      name: 'advancedConfig',
      desc: '',
      args: [],
    );
  }

  /// `Provides diverse configuration options`
  String get advancedConfigDesc {
    return Intl.message(
      'Provides diverse configuration options',
      name: 'advancedConfigDesc',
      desc: '',
      args: [],
    );
  }

  /// `{count} selected`
  String selectedCountTitle(Object count) {
    return Intl.message(
      '$count selected',
      name: 'selectedCountTitle',
      desc: '',
      args: [count],
    );
  }

  /// `Add rule`
  String get addRule {
    return Intl.message('Add rule', name: 'addRule', desc: '', args: []);
  }

  /// `Rule name`
  String get ruleName {
    return Intl.message('Rule name', name: 'ruleName', desc: '', args: []);
  }

  /// `Content`
  String get content {
    return Intl.message('Content', name: 'content', desc: '', args: []);
  }

  /// `Sub-rule`
  String get subRule {
    return Intl.message('Sub-rule', name: 'subRule', desc: '', args: []);
  }

  /// `Rule target`
  String get ruleTarget {
    return Intl.message('Rule target', name: 'ruleTarget', desc: '', args: []);
  }

  /// `Match target`
  String get matchTargetTitle {
    return Intl.message(
      'Match target',
      name: 'matchTargetTitle',
      desc: '',
      args: [],
    );
  }

  /// `MATCH-TARGET`
  String get matchTarget {
    return Intl.message(
      'MATCH-TARGET',
      name: 'matchTarget',
      desc: '',
      args: [],
    );
  }

  /// `Follow profile`
  String get followProfile {
    return Intl.message(
      'Follow profile',
      name: 'followProfile',
      desc: '',
      args: [],
    );
  }

  /// `Where rules targeting MATCH-TARGET go. Defaults to the target of the final MATCH rule in this profile.`
  String get matchTargetDesc {
    return Intl.message(
      'Where rules targeting MATCH-TARGET go. Defaults to the target of the final MATCH rule in this profile.',
      name: 'matchTargetDesc',
      desc: '',
      args: [],
    );
  }

  /// `Select MATCH-TARGET`
  String get selectMatchTarget {
    return Intl.message(
      'Select MATCH-TARGET',
      name: 'selectMatchTarget',
      desc: '',
      args: [],
    );
  }

  /// `Source IP`
  String get sourceIp {
    return Intl.message('Source IP', name: 'sourceIp', desc: '', args: []);
  }

  /// `Don't resolve IP`
  String get noResolve {
    return Intl.message(
      'Don\'t resolve IP',
      name: 'noResolve',
      desc: '',
      args: [],
    );
  }

  /// `Save the changes?`
  String get saveChanges {
    return Intl.message(
      'Save the changes?',
      name: 'saveChanges',
      desc: '',
      args: [],
    );
  }

  /// `Enabling causes some performance loss`
  String get findProcessModeDesc {
    return Intl.message(
      'Enabling causes some performance loss',
      name: 'findProcessModeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Only effective in mobile view`
  String get tabAnimationDesc {
    return Intl.message(
      'Only effective in mobile view',
      name: 'tabAnimationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Color schemes`
  String get colorSchemes {
    return Intl.message(
      'Color schemes',
      name: 'colorSchemes',
      desc: '',
      args: [],
    );
  }

  /// `Palette`
  String get palette {
    return Intl.message('Palette', name: 'palette', desc: '', args: []);
  }

  /// `Tonal spot`
  String get tonalSpotScheme {
    return Intl.message(
      'Tonal spot',
      name: 'tonalSpotScheme',
      desc: '',
      args: [],
    );
  }

  /// `Fidelity`
  String get fidelityScheme {
    return Intl.message('Fidelity', name: 'fidelityScheme', desc: '', args: []);
  }

  /// `Monochrome`
  String get monochromeScheme {
    return Intl.message(
      'Monochrome',
      name: 'monochromeScheme',
      desc: '',
      args: [],
    );
  }

  /// `Neutral`
  String get neutralScheme {
    return Intl.message('Neutral', name: 'neutralScheme', desc: '', args: []);
  }

  /// `Vibrant`
  String get vibrantScheme {
    return Intl.message('Vibrant', name: 'vibrantScheme', desc: '', args: []);
  }

  /// `Expressive`
  String get expressiveScheme {
    return Intl.message(
      'Expressive',
      name: 'expressiveScheme',
      desc: '',
      args: [],
    );
  }

  /// `Content`
  String get contentScheme {
    return Intl.message('Content', name: 'contentScheme', desc: '', args: []);
  }

  /// `Rainbow`
  String get rainbowScheme {
    return Intl.message('Rainbow', name: 'rainbowScheme', desc: '', args: []);
  }

  /// `Fruit salad`
  String get fruitSaladScheme {
    return Intl.message(
      'Fruit salad',
      name: 'fruitSaladScheme',
      desc: '',
      args: [],
    );
  }

  /// `Developer mode`
  String get developerMode {
    return Intl.message(
      'Developer mode',
      name: 'developerMode',
      desc: '',
      args: [],
    );
  }

  /// `Developer mode is enabled.`
  String get developerModeEnableTip {
    return Intl.message(
      'Developer mode is enabled.',
      name: 'developerModeEnableTip',
      desc: '',
      args: [],
    );
  }

  /// `Message test`
  String get messageTest {
    return Intl.message(
      'Message test',
      name: 'messageTest',
      desc: '',
      args: [],
    );
  }

  /// `This is a message.`
  String get messageTestTip {
    return Intl.message(
      'This is a message.',
      name: 'messageTestTip',
      desc: '',
      args: [],
    );
  }

  /// `Crash test`
  String get crashTest {
    return Intl.message('Crash test', name: 'crashTest', desc: '', args: []);
  }

  /// `Clear data`
  String get clearData {
    return Intl.message('Clear data', name: 'clearData', desc: '', args: []);
  }

  /// `Text scaling`
  String get textScale {
    return Intl.message('Text scaling', name: 'textScale', desc: '', args: []);
  }

  /// `Internet`
  String get internet {
    return Intl.message('Internet', name: 'internet', desc: '', args: []);
  }

  /// `System apps`
  String get systemApp {
    return Intl.message('System apps', name: 'systemApp', desc: '', args: []);
  }

  /// `No-network apps`
  String get noNetworkApp {
    return Intl.message(
      'No-network apps',
      name: 'noNetworkApp',
      desc: '',
      args: [],
    );
  }

  /// `Restore strategy`
  String get restoreStrategy {
    return Intl.message(
      'Restore strategy',
      name: 'restoreStrategy',
      desc: '',
      args: [],
    );
  }

  /// `Override`
  String get restoreStrategyOverride {
    return Intl.message(
      'Override',
      name: 'restoreStrategyOverride',
      desc: '',
      args: [],
    );
  }

  /// `Compatible`
  String get restoreStrategyCompatible {
    return Intl.message(
      'Compatible',
      name: 'restoreStrategyCompatible',
      desc: '',
      args: [],
    );
  }

  /// `Logs test`
  String get logsTest {
    return Intl.message('Logs test', name: 'logsTest', desc: '', args: []);
  }

  /// `{label} cannot be empty`
  String emptyTip(Object label) {
    return Intl.message(
      '$label cannot be empty',
      name: 'emptyTip',
      desc: '',
      args: [label],
    );
  }

  /// `{label} must be a URL`
  String urlTip(Object label) {
    return Intl.message(
      '$label must be a URL',
      name: 'urlTip',
      desc: '',
      args: [label],
    );
  }

  /// `{label} must be a number`
  String numberTip(Object label) {
    return Intl.message(
      '$label must be a number',
      name: 'numberTip',
      desc: '',
      args: [label],
    );
  }

  /// `Interval`
  String get interval {
    return Intl.message('Interval', name: 'interval', desc: '', args: []);
  }

  /// `{label} already exists`
  String existsTip(Object label) {
    return Intl.message(
      '$label already exists',
      name: 'existsTip',
      desc: '',
      args: [label],
    );
  }

  /// `{label} must be at most {max} characters`
  String maxLengthTip(Object label, Object max) {
    return Intl.message(
      '$label must be at most $max characters',
      name: 'maxLengthTip',
      desc: '',
      args: [label, max],
    );
  }

  /// `Separate multiple values with commas`
  String get multipleValuesTip {
    return Intl.message(
      'Separate multiple values with commas',
      name: 'multipleValuesTip',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete this {label}?`
  String deleteTip(Object label) {
    return Intl.message(
      'Are you sure you want to delete this $label?',
      name: 'deleteTip',
      desc: '',
      args: [label],
    );
  }

  /// `Are you sure you want to delete the selected {label}?`
  String deleteMultipTip(Object label) {
    return Intl.message(
      'Are you sure you want to delete the selected $label?',
      name: 'deleteMultipTip',
      desc: '',
      args: [label],
    );
  }

  /// `No {label} yet`
  String nullTip(Object label) {
    return Intl.message(
      'No $label yet',
      name: 'nullTip',
      desc: '',
      args: [label],
    );
  }

  /// `Script`
  String get script {
    return Intl.message('Script', name: 'script', desc: '', args: []);
  }

  /// `Color`
  String get color {
    return Intl.message('Color', name: 'color', desc: '', args: []);
  }

  /// `Unnamed`
  String get unnamed {
    return Intl.message('Unnamed', name: 'unnamed', desc: '', args: []);
  }

  /// `Please enter a script name`
  String get pleaseEnterScriptName {
    return Intl.message(
      'Please enter a script name',
      name: 'pleaseEnterScriptName',
      desc: '',
      args: [],
    );
  }

  /// `Mixed port`
  String get mixedPort {
    return Intl.message('Mixed port', name: 'mixedPort', desc: '', args: []);
  }

  /// `SOCKS port`
  String get socksPort {
    return Intl.message('SOCKS port', name: 'socksPort', desc: '', args: []);
  }

  /// `Redir port`
  String get redirPort {
    return Intl.message('Redir port', name: 'redirPort', desc: '', args: []);
  }

  /// `TProxy port`
  String get tproxyPort {
    return Intl.message('TProxy port', name: 'tproxyPort', desc: '', args: []);
  }

  /// `{label} must be between 1024 and 49151, 0 to disable`
  String portTip(Object label) {
    return Intl.message(
      '$label must be between 1024 and 49151, 0 to disable',
      name: 'portTip',
      desc: '',
      args: [label],
    );
  }

  /// `Please enter a different port`
  String get portConflictTip {
    return Intl.message(
      'Please enter a different port',
      name: 'portConflictTip',
      desc: '',
      args: [],
    );
  }

  /// `Import`
  String get import {
    return Intl.message('Import', name: 'import', desc: '', args: []);
  }

  /// `Import from file`
  String get importFile {
    return Intl.message(
      'Import from file',
      name: 'importFile',
      desc: '',
      args: [],
    );
  }

  /// `Import from URL`
  String get importUrl {
    return Intl.message(
      'Import from URL',
      name: 'importUrl',
      desc: '',
      args: [],
    );
  }

  /// `Start from scratch`
  String get startFromScratch {
    return Intl.message(
      'Start from scratch',
      name: 'startFromScratch',
      desc: '',
      args: [],
    );
  }

  /// `{label} details`
  String details(Object label) {
    return Intl.message(
      '$label details',
      name: 'details',
      desc: '',
      args: [label],
    );
  }

  /// `Creation time`
  String get creationTime {
    return Intl.message(
      'Creation time',
      name: 'creationTime',
      desc: '',
      args: [],
    );
  }

  /// `Process`
  String get process {
    return Intl.message('Process', name: 'process', desc: '', args: []);
  }

  /// `Host`
  String get host {
    return Intl.message('Host', name: 'host', desc: '', args: []);
  }

  /// `Destination`
  String get destination {
    return Intl.message('Destination', name: 'destination', desc: '', args: []);
  }

  /// `Destination GeoIP`
  String get destinationGeoIP {
    return Intl.message(
      'Destination GeoIP',
      name: 'destinationGeoIP',
      desc: '',
      args: [],
    );
  }

  /// `Destination IP ASN`
  String get destinationIPASN {
    return Intl.message(
      'Destination IP ASN',
      name: 'destinationIPASN',
      desc: '',
      args: [],
    );
  }

  /// `Special proxy`
  String get specialProxy {
    return Intl.message(
      'Special proxy',
      name: 'specialProxy',
      desc: '',
      args: [],
    );
  }

  /// `Special rules`
  String get specialRules {
    return Intl.message(
      'Special rules',
      name: 'specialRules',
      desc: '',
      args: [],
    );
  }

  /// `Remote destination`
  String get remoteDestination {
    return Intl.message(
      'Remote destination',
      name: 'remoteDestination',
      desc: '',
      args: [],
    );
  }

  /// `Network type`
  String get networkType {
    return Intl.message(
      'Network type',
      name: 'networkType',
      desc: '',
      args: [],
    );
  }

  /// `Proxy chain`
  String get proxyChains {
    return Intl.message('Proxy chain', name: 'proxyChains', desc: '', args: []);
  }

  /// `Collapse proxy chains`
  String get collapseProxyChains {
    return Intl.message(
      'Collapse proxy chains',
      name: 'collapseProxyChains',
      desc: '',
      args: [],
    );
  }

  /// `Hide middle nodes when a proxy chain has more than three nodes`
  String get collapseProxyChainsDesc {
    return Intl.message(
      'Hide middle nodes when a proxy chain has more than three nodes',
      name: 'collapseProxyChainsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Log`
  String get log {
    return Intl.message('Log', name: 'log', desc: '', args: []);
  }

  /// `Connection`
  String get connection {
    return Intl.message('Connection', name: 'connection', desc: '', args: []);
  }

  /// `Request`
  String get request {
    return Intl.message('Request', name: 'request', desc: '', args: []);
  }

  /// `Connected`
  String get connected {
    return Intl.message('Connected', name: 'connected', desc: '', args: []);
  }

  /// `Disconnected`
  String get disconnected {
    return Intl.message(
      'Disconnected',
      name: 'disconnected',
      desc: '',
      args: [],
    );
  }

  /// `Connecting`
  String get connecting {
    return Intl.message('Connecting', name: 'connecting', desc: '', args: []);
  }

  /// `Are you sure you want to restart the core?`
  String get restartCoreTip {
    return Intl.message(
      'Are you sure you want to restart the core?',
      name: 'restartCoreTip',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to force restart the core?`
  String get forceRestartCoreTip {
    return Intl.message(
      'Are you sure you want to force restart the core?',
      name: 'forceRestartCoreTip',
      desc: '',
      args: [],
    );
  }

  /// `DNS hijacking`
  String get dnsHijacking {
    return Intl.message(
      'DNS hijacking',
      name: 'dnsHijacking',
      desc: '',
      args: [],
    );
  }

  /// `Core status`
  String get coreStatus {
    return Intl.message('Core status', name: 'coreStatus', desc: '', args: []);
  }

  /// `Append system DNS`
  String get appendSystemDns {
    return Intl.message(
      'Append system DNS',
      name: 'appendSystemDns',
      desc: '',
      args: [],
    );
  }

  /// `Force-append the system DNS to the configuration`
  String get appendSystemDnsTip {
    return Intl.message(
      'Force-append the system DNS to the configuration',
      name: 'appendSystemDnsTip',
      desc: '',
      args: [],
    );
  }

  /// `Edit rule`
  String get editRule {
    return Intl.message('Edit rule', name: 'editRule', desc: '', args: []);
  }

  /// `Override mode`
  String get overrideMode {
    return Intl.message(
      'Override mode',
      name: 'overrideMode',
      desc: '',
      args: [],
    );
  }

  /// `Standard mode: overrides the basic configuration and offers simple rule additions`
  String get standardModeDesc {
    return Intl.message(
      'Standard mode: overrides the basic configuration and offers simple rule additions',
      name: 'standardModeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Script mode: uses external extension scripts to override the configuration in one click`
  String get scriptModeDesc {
    return Intl.message(
      'Script mode: uses external extension scripts to override the configuration in one click',
      name: 'scriptModeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Added rules`
  String get addedRules {
    return Intl.message('Added rules', name: 'addedRules', desc: '', args: []);
  }

  /// `Control global added rules`
  String get controlGlobalAddedRules {
    return Intl.message(
      'Control global added rules',
      name: 'controlGlobalAddedRules',
      desc: '',
      args: [],
    );
  }

  /// `Override script`
  String get overrideScript {
    return Intl.message(
      'Override script',
      name: 'overrideScript',
      desc: '',
      args: [],
    );
  }

  /// `Go to script configuration`
  String get goToConfigureScript {
    return Intl.message(
      'Go to script configuration',
      name: 'goToConfigureScript',
      desc: '',
      args: [],
    );
  }

  /// `Edit global rules`
  String get editGlobalRules {
    return Intl.message(
      'Edit global rules',
      name: 'editGlobalRules',
      desc: '',
      args: [],
    );
  }

  /// `External fetch`
  String get externalFetch {
    return Intl.message(
      'External fetch',
      name: 'externalFetch',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to force crash the core?`
  String get confirmForceCrashCore {
    return Intl.message(
      'Are you sure you want to force crash the core?',
      name: 'confirmForceCrashCore',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to clear all data?`
  String get confirmClearAllData {
    return Intl.message(
      'Are you sure you want to clear all data?',
      name: 'confirmClearAllData',
      desc: '',
      args: [],
    );
  }

  /// `Loading...`
  String get loading {
    return Intl.message('Loading...', name: 'loading', desc: '', args: []);
  }

  /// `{count, plural, =1{1 year ago} other{{count} years ago}}`
  String yearsAgo(num count) {
    return Intl.plural(
      count,
      one: '1 year ago',
      other: '$count years ago',
      name: 'yearsAgo',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 month ago} other{{count} months ago}}`
  String monthsAgo(num count) {
    return Intl.plural(
      count,
      one: '1 month ago',
      other: '$count months ago',
      name: 'monthsAgo',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 day ago} other{{count} days ago}}`
  String daysAgo(num count) {
    return Intl.plural(
      count,
      one: '1 day ago',
      other: '$count days ago',
      name: 'daysAgo',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 hour ago} other{{count} hours ago}}`
  String hoursAgo(num count) {
    return Intl.plural(
      count,
      one: '1 hour ago',
      other: '$count hours ago',
      name: 'hoursAgo',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 minute ago} other{{count} minutes ago}}`
  String minutesAgo(num count) {
    return Intl.plural(
      count,
      one: '1 minute ago',
      other: '$count minutes ago',
      name: 'minutesAgo',
      desc: '',
      args: [count],
    );
  }

  /// `Just now`
  String get justNow {
    return Intl.message('Just now', name: 'justNow', desc: '', args: []);
  }

  /// `Don't remind me again`
  String get noLongerRemind {
    return Intl.message(
      'Don\'t remind me again',
      name: 'noLongerRemind',
      desc: '',
      args: [],
    );
  }

  /// `Access control settings`
  String get accessControlSettings {
    return Intl.message(
      'Access control settings',
      name: 'accessControlSettings',
      desc: '',
      args: [],
    );
  }

  /// `Turn on`
  String get turnOn {
    return Intl.message('Turn on', name: 'turnOn', desc: '', args: []);
  }

  /// `Turn off`
  String get turnOff {
    return Intl.message('Turn off', name: 'turnOff', desc: '', args: []);
  }

  /// `VPN-related configuration change detected`
  String get vpnConfigChangeDetected {
    return Intl.message(
      'VPN-related configuration change detected',
      name: 'vpnConfigChangeDetected',
      desc: '',
      args: [],
    );
  }

  /// `Restart`
  String get restart {
    return Intl.message('Restart', name: 'restart', desc: '', args: []);
  }

  /// `Speed statistics`
  String get speedStatistics {
    return Intl.message(
      'Speed statistics',
      name: 'speedStatistics',
      desc: '',
      args: [],
    );
  }

  /// `This page has changes. Are you sure you want to reset?`
  String get resetPageChangesTip {
    return Intl.message(
      'This page has changes. Are you sure you want to reset?',
      name: 'resetPageChangesTip',
      desc: '',
      args: [],
    );
  }

  /// `Custom`
  String get overwriteTypeCustom {
    return Intl.message(
      'Custom',
      name: 'overwriteTypeCustom',
      desc: '',
      args: [],
    );
  }

  /// `Custom mode: fully customize proxy groups and rules`
  String get overwriteTypeCustomDesc {
    return Intl.message(
      'Custom mode: fully customize proxy groups and rules',
      name: 'overwriteTypeCustomDesc',
      desc: '',
      args: [],
    );
  }

  /// `Unknown network error`
  String get unknownNetworkError {
    return Intl.message(
      'Unknown network error',
      name: 'unknownNetworkError',
      desc: '',
      args: [],
    );
  }

  /// `Restore error`
  String get restoreException {
    return Intl.message(
      'Restore error',
      name: 'restoreException',
      desc: '',
      args: [],
    );
  }

  /// `Network error, please check your connection and try again`
  String get networkException {
    return Intl.message(
      'Network error, please check your connection and try again',
      name: 'networkException',
      desc: '',
      args: [],
    );
  }

  /// `Invalid backup file`
  String get invalidBackupFile {
    return Intl.message(
      'Invalid backup file',
      name: 'invalidBackupFile',
      desc: '',
      args: [],
    );
  }

  /// `Prune cache`
  String get pruneCache {
    return Intl.message('Prune cache', name: 'pruneCache', desc: '', args: []);
  }

  /// `Backup and restore`
  String get backupAndRestore {
    return Intl.message(
      'Backup and restore',
      name: 'backupAndRestore',
      desc: '',
      args: [],
    );
  }

  /// `Sync data via WebDAV or files`
  String get backupAndRestoreDesc {
    return Intl.message(
      'Sync data via WebDAV or files',
      name: 'backupAndRestoreDesc',
      desc: '',
      args: [],
    );
  }

  /// `Restore`
  String get restore {
    return Intl.message('Restore', name: 'restore', desc: '', args: []);
  }

  /// `Restore successful`
  String get restoreSuccess {
    return Intl.message(
      'Restore successful',
      name: 'restoreSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Restore data from WebDAV`
  String get restoreFromWebDAVDesc {
    return Intl.message(
      'Restore data from WebDAV',
      name: 'restoreFromWebDAVDesc',
      desc: '',
      args: [],
    );
  }

  /// `Restore data from a file`
  String get restoreFromFileDesc {
    return Intl.message(
      'Restore data from a file',
      name: 'restoreFromFileDesc',
      desc: '',
      args: [],
    );
  }

  /// `Restore profiles only`
  String get restoreOnlyConfig {
    return Intl.message(
      'Restore profiles only',
      name: 'restoreOnlyConfig',
      desc: '',
      args: [],
    );
  }

  /// `Restore all data`
  String get restoreAllData {
    return Intl.message(
      'Restore all data',
      name: 'restoreAllData',
      desc: '',
      args: [],
    );
  }

  /// `Add profile`
  String get addProfile {
    return Intl.message('Add profile', name: 'addProfile', desc: '', args: []);
  }

  /// `Delay test`
  String get delayTest {
    return Intl.message('Delay test', name: 'delayTest', desc: '', args: []);
  }

  /// `Proxy group is empty`
  String get proxyGroupEmpty {
    return Intl.message(
      'Proxy group is empty',
      name: 'proxyGroupEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Proxy group name cannot be empty`
  String get proxyGroupNameEmpty {
    return Intl.message(
      'Proxy group name cannot be empty',
      name: 'proxyGroupNameEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Duplicate proxy group name`
  String get proxyGroupNameDuplicate {
    return Intl.message(
      'Duplicate proxy group name',
      name: 'proxyGroupNameDuplicate',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to exit the current window?`
  String get confirmExitWindow {
    return Intl.message(
      'Are you sure you want to exit the current window?',
      name: 'confirmExitWindow',
      desc: '',
      args: [],
    );
  }

  /// `Data changes detected. Save them?`
  String get dataChangedSave {
    return Intl.message(
      'Data changes detected. Save them?',
      name: 'dataChangedSave',
      desc: '',
      args: [],
    );
  }

  /// `Select proxy providers`
  String get selectProxyProviders {
    return Intl.message(
      'Select proxy providers',
      name: 'selectProxyProviders',
      desc: '',
      args: [],
    );
  }

  /// `Proxy filter`
  String get proxyFilter {
    return Intl.message(
      'Proxy filter',
      name: 'proxyFilter',
      desc: '',
      args: [],
    );
  }

  /// `Optional`
  String get optional {
    return Intl.message('Optional', name: 'optional', desc: '', args: []);
  }

  /// `Max failures`
  String get maxFailedTimes {
    return Intl.message(
      'Max failures',
      name: 'maxFailedTimes',
      desc: '',
      args: [],
    );
  }

  /// `Test interval`
  String get testInterval {
    return Intl.message(
      'Test interval',
      name: 'testInterval',
      desc: '',
      args: [],
    );
  }

  /// `Exclude proxy filter`
  String get excludeProxyFilter {
    return Intl.message(
      'Exclude proxy filter',
      name: 'excludeProxyFilter',
      desc: '',
      args: [],
    );
  }

  /// `Exclude type`
  String get excludeType {
    return Intl.message(
      'Exclude type',
      name: 'excludeType',
      desc: '',
      args: [],
    );
  }

  /// `Expected status`
  String get expectedStatus {
    return Intl.message(
      'Expected status',
      name: 'expectedStatus',
      desc: '',
      args: [],
    );
  }

  /// `Select proxies`
  String get selectProxies {
    return Intl.message(
      'Select proxies',
      name: 'selectProxies',
      desc: '',
      args: [],
    );
  }

  /// `Enter the proxy group name`
  String get inputProxyGroupName {
    return Intl.message(
      'Enter the proxy group name',
      name: 'inputProxyGroupName',
      desc: '',
      args: [],
    );
  }

  /// `Helper service unavailable; TUN mode cannot be enabled. Reinstall FlClash to restore it.`
  String get helperCorruptTip {
    return Intl.message(
      'Helper service unavailable; TUN mode cannot be enabled. Reinstall FlClash to restore it.',
      name: 'helperCorruptTip',
      desc: '',
      args: [],
    );
  }

  /// `Windows refused to run FlClashCore.exe (error {code}). An app control policy such as Smart App Control or AppLocker blocks unsigned programs; allow FlClash in that policy or turn it off, then try again.`
  String coreBlockedByPolicyTip(Object code) {
    return Intl.message(
      'Windows refused to run FlClashCore.exe (error $code). An app control policy such as Smart App Control or AppLocker blocks unsigned programs; allow FlClash in that policy or turn it off, then try again.',
      name: 'coreBlockedByPolicyTip',
      desc: '',
      args: [code],
    );
  }

  /// `Windows Smart App Control blocked FlClashCore.exe because it is not signed. Open Windows Security → App & browser control → Smart App Control settings, choose Off, then start FlClash again. Smart App Control cannot be turned back on without reinstalling Windows.`
  String get coreBlockedBySmartAppControlTip {
    return Intl.message(
      'Windows Smart App Control blocked FlClashCore.exe because it is not signed. Open Windows Security → App & browser control → Smart App Control settings, choose Off, then start FlClash again. Smart App Control cannot be turned back on without reinstalling Windows.',
      name: 'coreBlockedBySmartAppControlTip',
      desc: '',
      args: [],
    );
  }

  /// `Hide from list`
  String get hideFromList {
    return Intl.message(
      'Hide from list',
      name: 'hideFromList',
      desc: '',
      args: [],
    );
  }

  /// `Test when used`
  String get testWhenUsed {
    return Intl.message(
      'Test when used',
      name: 'testWhenUsed',
      desc: '',
      args: [],
    );
  }

  /// `Disable UDP`
  String get disableUDP {
    return Intl.message('Disable UDP', name: 'disableUDP', desc: '', args: []);
  }

  /// `Are you sure you want to delete this proxy group?`
  String get confirmDeleteProxyGroup {
    return Intl.message(
      'Are you sure you want to delete this proxy group?',
      name: 'confirmDeleteProxyGroup',
      desc: '',
      args: [],
    );
  }

  /// `Rule is empty`
  String get ruleEmpty {
    return Intl.message('Rule is empty', name: 'ruleEmpty', desc: '', args: []);
  }

  /// `Enter the rule content`
  String get inputRuleContent {
    return Intl.message(
      'Enter the rule content',
      name: 'inputRuleContent',
      desc: '',
      args: [],
    );
  }

  /// `Rule set`
  String get ruleSet {
    return Intl.message('Rule set', name: 'ruleSet', desc: '', args: []);
  }

  /// `Please select a rule set`
  String get selectRuleSet {
    return Intl.message(
      'Please select a rule set',
      name: 'selectRuleSet',
      desc: '',
      args: [],
    );
  }

  /// `Split strategy`
  String get splitStrategy {
    return Intl.message(
      'Split strategy',
      name: 'splitStrategy',
      desc: '',
      args: [],
    );
  }

  /// `Please select a split strategy`
  String get selectSplitStrategy {
    return Intl.message(
      'Please select a split strategy',
      name: 'selectSplitStrategy',
      desc: '',
      args: [],
    );
  }

  /// `Please select a sub-rule`
  String get selectSubRule {
    return Intl.message(
      'Please select a sub-rule',
      name: 'selectSubRule',
      desc: '',
      args: [],
    );
  }

  /// `Don't resolve hostname`
  String get noResolveHostname {
    return Intl.message(
      'Don\'t resolve hostname',
      name: 'noResolveHostname',
      desc: '',
      args: [],
    );
  }

  /// `Match source IP`
  String get matchSourceIp {
    return Intl.message(
      'Match source IP',
      name: 'matchSourceIp',
      desc: '',
      args: [],
    );
  }

  /// `Basic info`
  String get basicInfo {
    return Intl.message('Basic info', name: 'basicInfo', desc: '', args: []);
  }

  /// `Additional parameters`
  String get additionalParameters {
    return Intl.message(
      'Additional parameters',
      name: 'additionalParameters',
      desc: '',
      args: [],
    );
  }

  /// `Proxy type`
  String get proxyType {
    return Intl.message('Proxy type', name: 'proxyType', desc: '', args: []);
  }

  /// `Basic strategies`
  String get basicStrategy {
    return Intl.message(
      'Basic strategies',
      name: 'basicStrategy',
      desc: '',
      args: [],
    );
  }

  /// `Edit proxy`
  String get editProxy {
    return Intl.message('Edit proxy', name: 'editProxy', desc: '', args: []);
  }

  /// `Include all proxy providers`
  String get includeAllProxyProviders {
    return Intl.message(
      'Include all proxy providers',
      name: 'includeAllProxyProviders',
      desc: '',
      args: [],
    );
  }

  /// `When enabled, the imported proxy providers are overridden`
  String get includeAllProxyProvidersTip {
    return Intl.message(
      'When enabled, the imported proxy providers are overridden',
      name: 'includeAllProxyProvidersTip',
      desc: '',
      args: [],
    );
  }

  /// `Add proxy providers`
  String get addProxyProviders {
    return Intl.message(
      'Add proxy providers',
      name: 'addProxyProviders',
      desc: '',
      args: [],
    );
  }

  /// `Include all proxies`
  String get includeAllProxies {
    return Intl.message(
      'Include all proxies',
      name: 'includeAllProxies',
      desc: '',
      args: [],
    );
  }

  /// `Imports all proxies outside proxy groups; extra proxy groups can be added below`
  String get includeAllProxiesTip {
    return Intl.message(
      'Imports all proxies outside proxy groups; extra proxy groups can be added below',
      name: 'includeAllProxiesTip',
      desc: '',
      args: [],
    );
  }

  /// `Proxies are empty`
  String get proxiesEmpty {
    return Intl.message(
      'Proxies are empty',
      name: 'proxiesEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Add proxies`
  String get addProxies {
    return Intl.message('Add proxies', name: 'addProxies', desc: '', args: []);
  }

  /// `Add proxy group`
  String get addProxyGroup {
    return Intl.message(
      'Add proxy group',
      name: 'addProxyGroup',
      desc: '',
      args: [],
    );
  }

  /// `Edit proxy group`
  String get editProxyGroup {
    return Intl.message(
      'Edit proxy group',
      name: 'editProxyGroup',
      desc: '',
      args: [],
    );
  }

  /// `Confirming will overwrite existing data`
  String get confirmOverwriteTip {
    return Intl.message(
      'Confirming will overwrite existing data',
      name: 'confirmOverwriteTip',
      desc: '',
      args: [],
    );
  }

  /// `Data detected in the configuration`
  String get configDataDetected {
    return Intl.message(
      'Data detected in the configuration',
      name: 'configDataDetected',
      desc: '',
      args: [],
    );
  }

  /// `Quick fill`
  String get quickFill {
    return Intl.message('Quick fill', name: 'quickFill', desc: '', args: []);
  }

  /// `Icon URL`
  String get iconUrl {
    return Intl.message('Icon URL', name: 'iconUrl', desc: '', args: []);
  }

  /// `Icon records`
  String get iconRecords {
    return Intl.message(
      'Icon records',
      name: 'iconRecords',
      desc: '',
      args: [],
    );
  }

  /// `No records`
  String get noRecords {
    return Intl.message('No records', name: 'noRecords', desc: '', args: []);
  }

  /// `Custom`
  String get custom {
    return Intl.message('Custom', name: 'custom', desc: '', args: []);
  }

  /// `Match the full domain`
  String get ruleActionDomainDesc {
    return Intl.message(
      'Match the full domain',
      name: 'ruleActionDomainDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match a domain suffix`
  String get ruleActionDomainSuffixDesc {
    return Intl.message(
      'Match a domain suffix',
      name: 'ruleActionDomainSuffixDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match a domain keyword`
  String get ruleActionDomainKeywordDesc {
    return Intl.message(
      'Match a domain keyword',
      name: 'ruleActionDomainKeywordDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match a domain regex`
  String get ruleActionDomainRegexDesc {
    return Intl.message(
      'Match a domain regex',
      name: 'ruleActionDomainRegexDesc',
      desc: '',
      args: [],
    );
  }

  /// `Wildcard match; only * and ? are supported`
  String get ruleActionDomainWildcardDesc {
    return Intl.message(
      'Wildcard match; only * and ? are supported',
      name: 'ruleActionDomainWildcardDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match domains in Geosite`
  String get ruleActionGeositeDesc {
    return Intl.message(
      'Match domains in Geosite',
      name: 'ruleActionGeositeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match an IP address range`
  String get ruleActionIpCidrDesc {
    return Intl.message(
      'Match an IP address range',
      name: 'ruleActionIpCidrDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match an IP address range; IP-CIDR6 is just an alias`
  String get ruleActionIpCidr6Desc {
    return Intl.message(
      'Match an IP address range; IP-CIDR6 is just an alias',
      name: 'ruleActionIpCidr6Desc',
      desc: '',
      args: [],
    );
  }

  /// `Match an IP suffix range`
  String get ruleActionIpSuffixDesc {
    return Intl.message(
      'Match an IP suffix range',
      name: 'ruleActionIpSuffixDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the IP's ASN`
  String get ruleActionIpAsnDesc {
    return Intl.message(
      'Match the IP\'s ASN',
      name: 'ruleActionIpAsnDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the IP's country code`
  String get ruleActionGeoipDesc {
    return Intl.message(
      'Match the IP\'s country code',
      name: 'ruleActionGeoipDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the source IP's country code`
  String get ruleActionSrcGeoipDesc {
    return Intl.message(
      'Match the source IP\'s country code',
      name: 'ruleActionSrcGeoipDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the source IP's ASN`
  String get ruleActionSrcIpAsnDesc {
    return Intl.message(
      'Match the source IP\'s ASN',
      name: 'ruleActionSrcIpAsnDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match a source IP address range`
  String get ruleActionSrcIpCidrDesc {
    return Intl.message(
      'Match a source IP address range',
      name: 'ruleActionSrcIpCidrDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match a source IP suffix range`
  String get ruleActionSrcIpSuffixDesc {
    return Intl.message(
      'Match a source IP suffix range',
      name: 'ruleActionSrcIpSuffixDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the destination port range`
  String get ruleActionDstPortDesc {
    return Intl.message(
      'Match the destination port range',
      name: 'ruleActionDstPortDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the source port range`
  String get ruleActionSrcPortDesc {
    return Intl.message(
      'Match the source port range',
      name: 'ruleActionSrcPortDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the inbound port`
  String get ruleActionInPortDesc {
    return Intl.message(
      'Match the inbound port',
      name: 'ruleActionInPortDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the inbound type`
  String get ruleActionInTypeDesc {
    return Intl.message(
      'Match the inbound type',
      name: 'ruleActionInTypeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the inbound username; separate multiple usernames with /`
  String get ruleActionInUserDesc {
    return Intl.message(
      'Match the inbound username; separate multiple usernames with /',
      name: 'ruleActionInUserDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the inbound name`
  String get ruleActionInNameDesc {
    return Intl.message(
      'Match the inbound name',
      name: 'ruleActionInNameDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the rematch name; separate multiple names with /`
  String get ruleActionRematchNameDesc {
    return Intl.message(
      'Match the rematch name; separate multiple names with /',
      name: 'ruleActionRematchNameDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by the full process path`
  String get ruleActionProcessPathDesc {
    return Intl.message(
      'Match by the full process path',
      name: 'ruleActionProcessPathDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by process path regex`
  String get ruleActionProcessPathRegexDesc {
    return Intl.message(
      'Match by process path regex',
      name: 'ruleActionProcessPathRegexDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by process path wildcard; only * and ? are supported`
  String get ruleActionProcessPathWildcardDesc {
    return Intl.message(
      'Match by process path wildcard; only * and ? are supported',
      name: 'ruleActionProcessPathWildcardDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by process name; matches the package name on Android`
  String get ruleActionProcessNameDesc {
    return Intl.message(
      'Match by process name; matches the package name on Android',
      name: 'ruleActionProcessNameDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by process name regex; matches the package name on Android`
  String get ruleActionProcessNameRegexDesc {
    return Intl.message(
      'Match by process name regex; matches the package name on Android',
      name: 'ruleActionProcessNameRegexDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by process name wildcard; only * and ? are supported`
  String get ruleActionProcessNameWildcardDesc {
    return Intl.message(
      'Match by process name wildcard; only * and ? are supported',
      name: 'ruleActionProcessNameWildcardDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the Linux user ID`
  String get ruleActionUidDesc {
    return Intl.message(
      'Match the Linux user ID',
      name: 'ruleActionUidDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match TCP or UDP`
  String get ruleActionNetworkDesc {
    return Intl.message(
      'Match TCP or UDP',
      name: 'ruleActionNetworkDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the DSCP mark (tproxy UDP inbound only)`
  String get ruleActionDscpDesc {
    return Intl.message(
      'Match the DSCP mark (tproxy UDP inbound only)',
      name: 'ruleActionDscpDesc',
      desc: '',
      args: [],
    );
  }

  /// `Reference a rule set; requires rule-providers`
  String get ruleActionRuleSetDesc {
    return Intl.message(
      'Reference a rule set; requires rule-providers',
      name: 'ruleActionRuleSetDesc',
      desc: '',
      args: [],
    );
  }

  /// `Logical rule AND`
  String get ruleActionAndDesc {
    return Intl.message(
      'Logical rule AND',
      name: 'ruleActionAndDesc',
      desc: '',
      args: [],
    );
  }

  /// `Logical rule OR`
  String get ruleActionOrDesc {
    return Intl.message(
      'Logical rule OR',
      name: 'ruleActionOrDesc',
      desc: '',
      args: [],
    );
  }

  /// `Logical rule NOT`
  String get ruleActionNotDesc {
    return Intl.message(
      'Logical rule NOT',
      name: 'ruleActionNotDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match into a sub-rule; mind the parentheses`
  String get ruleActionSubRuleDesc {
    return Intl.message(
      'Match into a sub-rule; mind the parentheses',
      name: 'ruleActionSubRuleDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match all requests, no conditions needed`
  String get ruleActionMatchDesc {
    return Intl.message(
      'Match all requests, no conditions needed',
      name: 'ruleActionMatchDesc',
      desc: '',
      args: [],
    );
  }

  /// `Sub-rule is empty`
  String get subRuleEmpty {
    return Intl.message(
      'Sub-rule is empty',
      name: 'subRuleEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Proxy providers cannot be empty`
  String get proxyProvidersNotEmpty {
    return Intl.message(
      'Proxy providers cannot be empty',
      name: 'proxyProvidersNotEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Content cannot be empty`
  String get contentNotEmpty {
    return Intl.message(
      'Content cannot be empty',
      name: 'contentNotEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Sub-rule cannot be empty`
  String get subRuleNotEmpty {
    return Intl.message(
      'Sub-rule cannot be empty',
      name: 'subRuleNotEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Split strategy cannot be empty`
  String get splitStrategyNotEmpty {
    return Intl.message(
      'Split strategy cannot be empty',
      name: 'splitStrategyNotEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Proxy providers are empty`
  String get proxyProvidersEmpty {
    return Intl.message(
      'Proxy providers are empty',
      name: 'proxyProvidersEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Timeout`
  String get timeout {
    return Intl.message('Timeout', name: 'timeout', desc: '', args: []);
  }

  /// `{subRule} is an invalid SUB_RULE`
  String invalidSubRule(Object subRule) {
    return Intl.message(
      '$subRule is an invalid SUB_RULE',
      name: 'invalidSubRule',
      desc: '',
      args: [subRule],
    );
  }

  /// `{target} is an invalid policy`
  String invalidPolicy(Object target) {
    return Intl.message(
      '$target is an invalid policy',
      name: 'invalidPolicy',
      desc: '',
      args: [target],
    );
  }

  /// `{providerName} is an invalid proxy provider`
  String invalidProxyProvider(Object providerName) {
    return Intl.message(
      '$providerName is an invalid proxy provider',
      name: 'invalidProxyProvider',
      desc: '',
      args: [providerName],
    );
  }

  /// `{proxyName} is an invalid proxy`
  String invalidProxy(Object proxyName) {
    return Intl.message(
      '$proxyName is an invalid proxy',
      name: 'invalidProxy',
      desc: '',
      args: [proxyName],
    );
  }

  /// `The current proxy group is abnormal`
  String get proxyGroupDetectedAbnormal {
    return Intl.message(
      'The current proxy group is abnormal',
      name: 'proxyGroupDetectedAbnormal',
      desc: '',
      args: [],
    );
  }

  /// `The selected proxy providers are abnormal`
  String get proxyProviderDetectedAbnormal {
    return Intl.message(
      'The selected proxy providers are abnormal',
      name: 'proxyProviderDetectedAbnormal',
      desc: '',
      args: [],
    );
  }

  /// `The selected proxies are abnormal`
  String get proxyDetectedAbnormal {
    return Intl.message(
      'The selected proxies are abnormal',
      name: 'proxyDetectedAbnormal',
      desc: '',
      args: [],
    );
  }

  /// `Create profile`
  String get createProfile {
    return Intl.message(
      'Create profile',
      name: 'createProfile',
      desc: '',
      args: [],
    );
  }

  /// `Location permission required`
  String get locationPermissionRequired {
    return Intl.message(
      'Location permission required',
      name: 'locationPermissionRequired',
      desc: '',
      args: [],
    );
  }

  /// `1. Open System Settings > Privacy & Security\n2. Choose Location Services\n3. Find and check {appName} in the list\n\nWhen you are done, return to the app to continue. Thank you for your cooperation.`
  String locationPermissionGuide(Object appName) {
    return Intl.message(
      '1. Open System Settings > Privacy & Security\n2. Choose Location Services\n3. Find and check $appName in the list\n\nWhen you are done, return to the app to continue. Thank you for your cooperation.',
      name: 'locationPermissionGuide',
      desc: '',
      args: [appName],
    );
  }

  /// `Prerequisites`
  String get prerequisites {
    return Intl.message(
      'Prerequisites',
      name: 'prerequisites',
      desc: '',
      args: [],
    );
  }

  /// `Ignore battery optimization`
  String get ignoreBatteryOptimization {
    return Intl.message(
      'Ignore battery optimization',
      name: 'ignoreBatteryOptimization',
      desc: '',
      args: [],
    );
  }

  /// `To keep the app running in the background, disable battery optimization for it. Tap to open settings.`
  String get batteryOptimizationDesc {
    return Intl.message(
      'To keep the app running in the background, disable battery optimization for it. Tap to open settings.',
      name: 'batteryOptimizationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Location permission`
  String get locationPermission {
    return Intl.message(
      'Location permission',
      name: 'locationPermission',
      desc: '',
      args: [],
    );
  }

  /// `The system requires location permission to read the Wi-Fi name. On Android choose "Allow all the time", otherwise the Wi-Fi name cannot be read while the app is in the background.`
  String get locationPermissionDesc {
    return Intl.message(
      'The system requires location permission to read the Wi-Fi name. On Android choose "Allow all the time", otherwise the Wi-Fi name cannot be read while the app is in the background.',
      name: 'locationPermissionDesc',
      desc: '',
      args: [],
    );
  }

  /// `Exclude SSIDs`
  String get excludeSsids {
    return Intl.message(
      'Exclude SSIDs',
      name: 'excludeSsids',
      desc: '',
      args: [],
    );
  }

  /// `When connected to Wi-Fi with an excluded SSID, the app's running state switches automatically`
  String get excludeSsidsDesc {
    return Intl.message(
      'When connected to Wi-Fi with an excluded SSID, the app\'s running state switches automatically',
      name: 'excludeSsidsDesc',
      desc: '',
      args: [],
    );
  }

  /// `SSIDs are empty`
  String get ssidsEmpty {
    return Intl.message(
      'SSIDs are empty',
      name: 'ssidsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `On demand`
  String get onDemand {
    return Intl.message('On demand', name: 'onDemand', desc: '', args: []);
  }

  /// `Configure the app's running state for specific scenarios`
  String get onDemandDesc {
    return Intl.message(
      'Configure the app\'s running state for specific scenarios',
      name: 'onDemandDesc',
      desc: '',
      args: [],
    );
  }

  /// `Location permission was denied, so the current Wi-Fi name cannot be read. Please enable location permission manually in system settings.`
  String get locationPermissionDeniedMessage {
    return Intl.message(
      'Location permission was denied, so the current Wi-Fi name cannot be read. Please enable location permission manually in system settings.',
      name: 'locationPermissionDeniedMessage',
      desc: '',
      args: [],
    );
  }

  /// `Add SSID`
  String get addSsid {
    return Intl.message('Add SSID', name: 'addSsid', desc: '', args: []);
  }

  /// `Edit SSID`
  String get editSsid {
    return Intl.message('Edit SSID', name: 'editSsid', desc: '', args: []);
  }

  /// `Authorized`
  String get authorized {
    return Intl.message('Authorized', name: 'authorized', desc: '', args: []);
  }

  /// `Tap to authorize`
  String get tapToAuthorize {
    return Intl.message(
      'Tap to authorize',
      name: 'tapToAuthorize',
      desc: '',
      args: [],
    );
  }

  /// `Suspended...`
  String get suspended {
    return Intl.message('Suspended...', name: 'suspended', desc: '', args: []);
  }

  /// `Geo options`
  String get geoOptions {
    return Intl.message('Geo options', name: 'geoOptions', desc: '', args: []);
  }

  /// `Auto update`
  String get geoAutoUpdate {
    return Intl.message(
      'Auto update',
      name: 'geoAutoUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Auto-update interval`
  String get geoAutoUpdateInterval {
    return Intl.message(
      'Auto-update interval',
      name: 'geoAutoUpdateInterval',
      desc: '',
      args: [],
    );
  }

  /// `The auto-update interval must be greater than 0`
  String get geoAutoUpdateIntervalTip {
    return Intl.message(
      'The auto-update interval must be greater than 0',
      name: 'geoAutoUpdateIntervalTip',
      desc: '',
      args: [],
    );
  }

  /// `hours`
  String get hours {
    return Intl.message('hours', name: 'hours', desc: '', args: []);
  }

  /// `{count, plural, =1{1 hour} other{{count} hours}}`
  String hoursCount(num count) {
    return Intl.plural(
      count,
      one: '1 hour',
      other: '$count hours',
      name: 'hoursCount',
      desc: '',
      args: [count],
    );
  }

  /// `Geo resources`
  String get geoResources {
    return Intl.message(
      'Geo resources',
      name: 'geoResources',
      desc: '',
      args: [],
    );
  }

  /// `{name} is already up to date`
  String geoSkipped(Object name) {
    return Intl.message(
      '$name is already up to date',
      name: 'geoSkipped',
      desc: '',
      args: [name],
    );
  }

  /// `{name} updated`
  String geoUpdated(Object name) {
    return Intl.message(
      '$name updated',
      name: 'geoUpdated',
      desc: '',
      args: [name],
    );
  }

  /// `Updating {name}...`
  String geoUpdating(Object name) {
    return Intl.message(
      'Updating $name...',
      name: 'geoUpdating',
      desc: '',
      args: [name],
    );
  }

  /// `{count, plural, =1{1 second} other{{count} seconds}}`
  String secondsCount(num count) {
    return Intl.plural(
      count,
      one: '1 second',
      other: '$count seconds',
      name: 'secondsCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 entry} other{{count} entries}}`
  String entriesCount(num count) {
    return Intl.plural(
      count,
      one: '1 entry',
      other: '$count entries',
      name: 'entriesCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 proxy} other{{count} proxies}}`
  String proxiesCount(num count) {
    return Intl.plural(
      count,
      one: '1 proxy',
      other: '$count proxies',
      name: 'proxiesCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 rule} other{{count} rules}}`
  String rulesCount(num count) {
    return Intl.plural(
      count,
      one: '1 rule',
      other: '$count rules',
      name: 'rulesCount',
      desc: '',
      args: [count],
    );
  }

  /// `Breaking changes`
  String get changelogBreaking {
    return Intl.message(
      'Breaking changes',
      name: 'changelogBreaking',
      desc: '',
      args: [],
    );
  }

  /// `New features`
  String get changelogFeatures {
    return Intl.message(
      'New features',
      name: 'changelogFeatures',
      desc: '',
      args: [],
    );
  }

  /// `Bug fixes`
  String get changelogFixes {
    return Intl.message(
      'Bug fixes',
      name: 'changelogFixes',
      desc: '',
      args: [],
    );
  }

  /// `Performance`
  String get changelogPerformance {
    return Intl.message(
      'Performance',
      name: 'changelogPerformance',
      desc: '',
      args: [],
    );
  }

  /// `Reverts`
  String get changelogReverts {
    return Intl.message(
      'Reverts',
      name: 'changelogReverts',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get close {
    return Intl.message('Close', name: 'close', desc: '', args: []);
  }

  /// `Back`
  String get back {
    return Intl.message('Back', name: 'back', desc: '', args: []);
  }

  /// `Minimize`
  String get minimize {
    return Intl.message('Minimize', name: 'minimize', desc: '', args: []);
  }

  /// `Maximize`
  String get maximize {
    return Intl.message('Maximize', name: 'maximize', desc: '', args: []);
  }

  /// `Restore down`
  String get unmaximize {
    return Intl.message('Restore down', name: 'unmaximize', desc: '', args: []);
  }

  /// `Pin window`
  String get pinWindow {
    return Intl.message('Pin window', name: 'pinWindow', desc: '', args: []);
  }

  /// `Unpin window`
  String get unpinWindow {
    return Intl.message(
      'Unpin window',
      name: 'unpinWindow',
      desc: '',
      args: [],
    );
  }

  /// `Exit full screen`
  String get exitFullScreen {
    return Intl.message(
      'Exit full screen',
      name: 'exitFullScreen',
      desc: '',
      args: [],
    );
  }

  /// `Toggle labels`
  String get toggleLabel {
    return Intl.message(
      'Toggle labels',
      name: 'toggleLabel',
      desc: '',
      args: [],
    );
  }

  /// `Flashlight`
  String get torch {
    return Intl.message('Flashlight', name: 'torch', desc: '', args: []);
  }

  /// `Choose from album`
  String get pickFromAlbum {
    return Intl.message(
      'Choose from album',
      name: 'pickFromAlbum',
      desc: '',
      args: [],
    );
  }

  /// `Block connection`
  String get blockConnection {
    return Intl.message(
      'Block connection',
      name: 'blockConnection',
      desc: '',
      args: [],
    );
  }

  /// `Close connections`
  String get closeConnections {
    return Intl.message(
      'Close connections',
      name: 'closeConnections',
      desc: '',
      args: [],
    );
  }

  /// `Scroll to selected`
  String get scrollToSelected {
    return Intl.message(
      'Scroll to selected',
      name: 'scrollToSelected',
      desc: '',
      args: [],
    );
  }

  /// `Expand`
  String get showMore {
    return Intl.message('Expand', name: 'showMore', desc: '', args: []);
  }

  /// `Collapse`
  String get showLess {
    return Intl.message('Collapse', name: 'showLess', desc: '', args: []);
  }

  /// `Previous match`
  String get previousMatch {
    return Intl.message(
      'Previous match',
      name: 'previousMatch',
      desc: '',
      args: [],
    );
  }

  /// `Next match`
  String get nextMatch {
    return Intl.message('Next match', name: 'nextMatch', desc: '', args: []);
  }

  /// `Clear search`
  String get clearSearch {
    return Intl.message(
      'Clear search',
      name: 'clearSearch',
      desc: '',
      args: [],
    );
  }

  /// `Add widget`
  String get addWidget {
    return Intl.message('Add widget', name: 'addWidget', desc: '', args: []);
  }

  /// `Show password`
  String get showPassword {
    return Intl.message(
      'Show password',
      name: 'showPassword',
      desc: '',
      args: [],
    );
  }

  /// `Hide password`
  String get hidePassword {
    return Intl.message(
      'Hide password',
      name: 'hidePassword',
      desc: '',
      args: [],
    );
  }

  /// `Authorize`
  String get authorize {
    return Intl.message('Authorize', name: 'authorize', desc: '', args: []);
  }

  /// `App list permission required`
  String get installedAppsPermissionRequired {
    return Intl.message(
      'App list permission required',
      name: 'installedAppsPermissionRequired',
      desc: '',
      args: [],
    );
  }

  /// `This system hides the installed app list until the permission is granted. Authorize it to configure the per-app proxy.`
  String get installedAppsPermissionDesc {
    return Intl.message(
      'This system hides the installed app list until the permission is granted. Authorize it to configure the per-app proxy.',
      name: 'installedAppsPermissionDesc',
      desc: '',
      args: [],
    );
  }

  /// `The app list permission was denied, so installed apps cannot be listed. Please grant it manually in system settings.`
  String get installedAppsPermissionDeniedMessage {
    return Intl.message(
      'The app list permission was denied, so installed apps cannot be listed. Please grant it manually in system settings.',
      name: 'installedAppsPermissionDeniedMessage',
      desc: '',
      args: [],
    );
  }

  /// `Age Secret Key (Optional)`
  String get ageSecretKeyOptional {
    return Intl.message(
      'Age Secret Key (Optional)',
      name: 'ageSecretKeyOptional',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid Age secret key (must start with AGE-SECRET-KEY-)`
  String get ageSecretKeyInvalidValidationDesc {
    return Intl.message(
      'Please enter a valid Age secret key (must start with AGE-SECRET-KEY-)',
      name: 'ageSecretKeyInvalidValidationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Age Key Generation`
  String get ageKeyGenerateTitle {
    return Intl.message(
      'Age Key Generation',
      name: 'ageKeyGenerateTitle',
      desc: '',
      args: [],
    );
  }

  /// `Age Private Key`
  String get agePrivateKeyLabel {
    return Intl.message(
      'Age Private Key',
      name: 'agePrivateKeyLabel',
      desc: '',
      args: [],
    );
  }

  /// `Age Public Key`
  String get agePublicKeyLabel {
    return Intl.message(
      'Age Public Key',
      name: 'agePublicKeyLabel',
      desc: '',
      args: [],
    );
  }

  /// `Generate from Age private key`
  String get generateFromPrivateKey {
    return Intl.message(
      'Generate from Age private key',
      name: 'generateFromPrivateKey',
      desc: '',
      args: [],
    );
  }

  /// `X25519 key pair generated, please keep it safe`
  String get ageKeyPairGeneratedSuccess {
    return Intl.message(
      'X25519 key pair generated, please keep it safe',
      name: 'ageKeyPairGeneratedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a correct Age private key first`
  String get agePrivateKeyRequired {
    return Intl.message(
      'Please enter a correct Age private key first',
      name: 'agePrivateKeyRequired',
      desc: '',
      args: [],
    );
  }

  /// `Generate`
  String get generateSecret {
    return Intl.message('Generate', name: 'generateSecret', desc: '', args: []);
  }

  /// `Show real-time network speed`
  String get networkSpeedNotification {
    return Intl.message(
      'Show real-time network speed',
      name: 'networkSpeedNotification',
      desc: '',
      args: [],
    );
  }

  /// `Show real-time network speed in the system status area; may slightly increase power usage`
  String get networkSpeedNotificationDesc {
    return Intl.message(
      'Show real-time network speed in the system status area; may slightly increase power usage',
      name: 'networkSpeedNotificationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Show proxy selection in tray`
  String get showTrayProxySelection {
    return Intl.message(
      'Show proxy selection in tray',
      name: 'showTrayProxySelection',
      desc: '',
      args: [],
    );
  }

  /// `Show proxy groups and nodes in the tray menu for quick switching`
  String get showTrayProxySelectionDesc {
    return Intl.message(
      'Show proxy groups and nodes in the tray menu for quick switching',
      name: 'showTrayProxySelectionDesc',
      desc: '',
      args: [],
    );
  }

  /// `Suspend support`
  String get suspendSupport {
    return Intl.message(
      'Suspend support',
      name: 'suspendSupport',
      desc: '',
      args: [],
    );
  }

  /// `Suspend the core while the device is idle to reduce battery usage`
  String get suspendSupportDesc {
    return Intl.message(
      'Suspend the core while the device is idle to reduce battery usage',
      name: 'suspendSupportDesc',
      desc: '',
      args: [],
    );
  }

  /// `Upload traffic`
  String get uploadTraffic {
    return Intl.message(
      'Upload traffic',
      name: 'uploadTraffic',
      desc: '',
      args: [],
    );
  }

  /// `Download traffic`
  String get downloadTraffic {
    return Intl.message(
      'Download traffic',
      name: 'downloadTraffic',
      desc: '',
      args: [],
    );
  }

  /// `Upload speed`
  String get uploadSpeed {
    return Intl.message(
      'Upload speed',
      name: 'uploadSpeed',
      desc: '',
      args: [],
    );
  }

  /// `Download speed`
  String get downloadSpeed {
    return Intl.message(
      'Download speed',
      name: 'downloadSpeed',
      desc: '',
      args: [],
    );
  }

  /// `Style settings`
  String get styleSettings {
    return Intl.message(
      'Style settings',
      name: 'styleSettings',
      desc: '',
      args: [],
    );
  }

  /// `Strict route`
  String get strictRoute {
    return Intl.message(
      'Strict route',
      name: 'strictRoute',
      desc: '',
      args: [],
    );
  }

  /// `Use TUN strict routing mode`
  String get strictRouteDesc {
    return Intl.message(
      'Use TUN strict routing mode',
      name: 'strictRouteDesc',
      desc: '',
      args: [],
    );
  }

  /// `ICMP forwarding`
  String get icmpForwarding {
    return Intl.message(
      'ICMP forwarding',
      name: 'icmpForwarding',
      desc: '',
      args: [],
    );
  }

  /// `Enable ICMP ping`
  String get icmpForwardingDesc {
    return Intl.message(
      'Enable ICMP ping',
      name: 'icmpForwardingDesc',
      desc: '',
      args: [],
    );
  }

  /// `Forward UDP multicast`
  String get forwardMulticast {
    return Intl.message(
      'Forward UDP multicast',
      name: 'forwardMulticast',
      desc: '',
      args: [],
    );
  }

  /// `Forward UDP multicast packets through TUN`
  String get forwardMulticastDesc {
    return Intl.message(
      'Forward UDP multicast packets through TUN',
      name: 'forwardMulticastDesc',
      desc: '',
      args: [],
    );
  }

  /// `DNS hijack`
  String get dnsHijack {
    return Intl.message('DNS hijack', name: 'dnsHijack', desc: '', args: []);
  }

  /// `Redirect DNS queries to the internal DNS module`
  String get dnsHijackDesc {
    return Intl.message(
      'Redirect DNS queries to the internal DNS module',
      name: 'dnsHijackDesc',
      desc: '',
      args: [],
    );
  }

  /// `System DNS mode`
  String get tunDnsMode {
    return Intl.message(
      'System DNS mode',
      name: 'tunDnsMode',
      desc: '',
      args: [],
    );
  }

  /// `Disabled`
  String get tunDnsModeDisabled {
    return Intl.message(
      'Disabled',
      name: 'tunDnsModeDisabled',
      desc: '',
      args: [],
    );
  }

  /// `Native`
  String get tunDnsModeNative {
    return Intl.message('Native', name: 'tunDnsModeNative', desc: '', args: []);
  }

  /// `Hijack`
  String get tunDnsModeHijack {
    return Intl.message('Hijack', name: 'tunDnsModeHijack', desc: '', args: []);
  }

  /// `NAT enhancement`
  String get endpointIndependentNat {
    return Intl.message(
      'NAT enhancement',
      name: 'endpointIndependentNat',
      desc: '',
      args: [],
    );
  }

  /// `Optimize UDP and P2P application connectivity`
  String get endpointIndependentNatDesc {
    return Intl.message(
      'Optimize UDP and P2P application connectivity',
      name: 'endpointIndependentNatDesc',
      desc: '',
      args: [],
    );
  }

  /// `High priority auto launch`
  String get highPriorityAutoLaunch {
    return Intl.message(
      'High priority auto launch',
      name: 'highPriorityAutoLaunch',
      desc: '',
      args: [],
    );
  }

  /// `Use a Windows scheduled task to start earlier`
  String get highPriorityAutoLaunchDesc {
    return Intl.message(
      'Use a Windows scheduled task to start earlier',
      name: 'highPriorityAutoLaunchDesc',
      desc: '',
      args: [],
    );
  }

  /// `Ignore certificate validation`
  String get ignoreCertificateErrors {
    return Intl.message(
      'Ignore certificate validation',
      name: 'ignoreCertificateErrors',
      desc: '',
      args: [],
    );
  }

  /// `Allow HTTPS connections with invalid certificates. This reduces security`
  String get ignoreCertificateErrorsDesc {
    return Intl.message(
      'Allow HTTPS connections with invalid certificates. This reduces security',
      name: 'ignoreCertificateErrorsDesc',
      desc: '',
      args: [],
    );
  }

  /// `UI info update interval`
  String get uiUpdateInterval {
    return Intl.message(
      'UI info update interval',
      name: 'uiUpdateInterval',
      desc: '',
      args: [],
    );
  }

  /// `{interval} · Idle {idleInterval}`
  String uiUpdateIntervalDesc(Object interval, Object idleInterval) {
    return Intl.message(
      '$interval · Idle $idleInterval',
      name: 'uiUpdateIntervalDesc',
      desc: '',
      args: [interval, idleInterval],
    );
  }

  /// `Idle when unfocused`
  String get uiUpdateIdleWhenUnfocused {
    return Intl.message(
      'Idle when unfocused',
      name: 'uiUpdateIdleWhenUnfocused',
      desc: '',
      args: [],
    );
  }

  /// `Use the idle update interval when the app window loses focus`
  String get uiUpdateIdleWhenUnfocusedDesc {
    return Intl.message(
      'Use the idle update interval when the app window loses focus',
      name: 'uiUpdateIdleWhenUnfocusedDesc',
      desc: '',
      args: [],
    );
  }

  /// `Idle update interval`
  String get uiUpdateIdleInterval {
    return Intl.message(
      'Idle update interval',
      name: 'uiUpdateIdleInterval',
      desc: '',
      args: [],
    );
  }

  /// `{interval} · Idle disabled`
  String uiUpdateIntervalIdleDisabledDesc(Object interval) {
    return Intl.message(
      '$interval · Idle disabled',
      name: 'uiUpdateIntervalIdleDisabledDesc',
      desc: '',
      args: [interval],
    );
  }

  /// `Collapse`
  String get collapse {
    return Intl.message('Collapse', name: 'collapse', desc: '', args: []);
  }

  /// `Swipe to switch pages`
  String get swipeToSwitchPage {
    return Intl.message(
      'Swipe to switch pages',
      name: 'swipeToSwitchPage',
      desc: '',
      args: [],
    );
  }

  /// `Clear`
  String get clear {
    return Intl.message('Clear', name: 'clear', desc: '', args: []);
  }

  /// `Filter`
  String get filter {
    return Intl.message('Filter', name: 'filter', desc: '', args: []);
  }

  /// `No filter conditions`
  String get noFilterCondition {
    return Intl.message(
      'No filter conditions',
      name: 'noFilterCondition',
      desc: '',
      args: [],
    );
  }

  /// `Regex search`
  String get regexSearch {
    return Intl.message(
      'Regex search',
      name: 'regexSearch',
      desc: '',
      args: [],
    );
  }

  /// `Enable external controller`
  String get enableExternalController {
    return Intl.message(
      'Enable external controller',
      name: 'enableExternalController',
      desc: '',
      args: [],
    );
  }

  /// `Allow LAN access`
  String get allowLanAccess {
    return Intl.message(
      'Allow LAN access',
      name: 'allowLanAccess',
      desc: '',
      args: [],
    );
  }

  /// `Allow access to the external controller from the LAN`
  String get allowLanAccessDesc {
    return Intl.message(
      'Allow access to the external controller from the LAN',
      name: 'allowLanAccessDesc',
      desc: '',
      args: [],
    );
  }

  /// `Listening port`
  String get listeningPort {
    return Intl.message(
      'Listening port',
      name: 'listeningPort',
      desc: '',
      args: [],
    );
  }

  /// `Random`
  String get random {
    return Intl.message('Random', name: 'random', desc: '', args: []);
  }

  /// `High performance Geo matcher`
  String get geositeMatcher {
    return Intl.message(
      'High performance Geo matcher',
      name: 'geositeMatcher',
      desc: '',
      args: [],
    );
  }

  /// `Enabling will use the minimal perfect hash algorithm for matching`
  String get geositeMatcherDesc {
    return Intl.message(
      'Enabling will use the minimal perfect hash algorithm for matching',
      name: 'geositeMatcherDesc',
      desc: '',
      args: [],
    );
  }

  /// `Close connections prompt`
  String get promptCloseConnections {
    return Intl.message(
      'Close connections prompt',
      name: 'promptCloseConnections',
      desc: '',
      args: [],
    );
  }

  /// `Ask whether to close connections after changing node`
  String get promptCloseConnectionsDesc {
    return Intl.message(
      'Ask whether to close connections after changing node',
      name: 'promptCloseConnectionsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Close connections using the previous proxy?`
  String get closeConnectionsPrompt {
    return Intl.message(
      'Close connections using the previous proxy?',
      name: 'closeConnectionsPrompt',
      desc: '',
      args: [],
    );
  }

  /// `Monochrome tray icon`
  String get monochromeTrayIcon {
    return Intl.message(
      'Monochrome tray icon',
      name: 'monochromeTrayIcon',
      desc: '',
      args: [],
    );
  }

  /// `Predictive back`
  String get predictiveBack {
    return Intl.message(
      'Predictive back',
      name: 'predictiveBack',
      desc: '',
      args: [],
    );
  }

  /// `Level`
  String get level {
    return Intl.message('Level', name: 'level', desc: '', args: []);
  }

  /// `Header`
  String get header {
    return Intl.message('Header', name: 'header', desc: '', args: []);
  }

  /// `Prefer HTTP/3`
  String get preferH3 {
    return Intl.message('Prefer HTTP/3', name: 'preferH3', desc: '', args: []);
  }

  /// `When disabled, AAAA queries return an empty result`
  String get dnsIPv6Desc {
    return Intl.message(
      'When disabled, AAAA queries return an empty result',
      name: 'dnsIPv6Desc',
      desc: '',
      args: [],
    );
  }

  /// `Domains matched in Fake IP mode receive real IP addresses instead of Fake IP addresses`
  String get fakeipFilterDesc {
    return Intl.message(
      'Domains matched in Fake IP mode receive real IP addresses instead of Fake IP addresses',
      name: 'fakeipFilterDesc',
      desc: '',
      args: [],
    );
  }

  /// `Checks the hosts entries in the configuration before querying upstream DNS servers`
  String get useHostsDesc {
    return Intl.message(
      'Checks the hosts entries in the configuration before querying upstream DNS servers',
      name: 'useHostsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Checks the operating system's hosts file when resolving domain names`
  String get useSystemHostsDesc {
    return Intl.message(
      'Checks the operating system\'s hosts file when resolving domain names',
      name: 'useSystemHostsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Proxy nameserver policy`
  String get proxyNameserverPolicy {
    return Intl.message(
      'Proxy nameserver policy',
      name: 'proxyNameserverPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Specify the nameserver policy for proxy nodes`
  String get proxyNameserverPolicyDesc {
    return Intl.message(
      'Specify the nameserver policy for proxy nodes',
      name: 'proxyNameserverPolicyDesc',
      desc: '',
      args: [],
    );
  }

  /// `Checks nameserver results against GeoIP code; results outside that region use fallback`
  String get fallbackGeoipDesc {
    return Intl.message(
      'Checks nameserver results against GeoIP code; results outside that region use fallback',
      name: 'fallbackGeoipDesc',
      desc: '',
      args: [],
    );
  }

  /// `Domains matching these GeoSite categories use fallback directly`
  String get fallbackGeositeDesc {
    return Intl.message(
      'Domains matching these GeoSite categories use fallback directly',
      name: 'fallbackGeositeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Nameserver results matching these CIDR prefixes are replaced with fallback results`
  String get fallbackIpcidrDesc {
    return Intl.message(
      'Nameserver results matching these CIDR prefixes are replaced with fallback results',
      name: 'fallbackIpcidrDesc',
      desc: '',
      args: [],
    );
  }

  /// `Matching domains use fallback directly without querying nameserver`
  String get fallbackDomainDesc {
    return Intl.message(
      'Matching domains use fallback directly without querying nameserver',
      name: 'fallbackDomainDesc',
      desc: '',
      args: [],
    );
  }

  /// `Icon source`
  String get iconSource {
    return Intl.message('Icon source', name: 'iconSource', desc: '', args: []);
  }

  /// `Config only`
  String get onlyConfig {
    return Intl.message('Config only', name: 'onlyConfig', desc: '', args: []);
  }

  /// `Emoji only`
  String get onlyEmoji {
    return Intl.message('Emoji only', name: 'onlyEmoji', desc: '', args: []);
  }

  /// `MTU`
  String get mtu {
    return Intl.message('MTU', name: 'mtu', desc: '', args: []);
  }

  /// `MTU must be an integer between 1 and 65535`
  String get mtuRangeTip {
    return Intl.message(
      'MTU must be an integer between 1 and 65535',
      name: 'mtuRangeTip',
      desc: '',
      args: [],
    );
  }

  /// `Goroutines`
  String get goroutineInfo {
    return Intl.message(
      'Goroutines',
      name: 'goroutineInfo',
      desc: '',
      args: [],
    );
  }

  /// `Connection count`
  String get connectionInfo {
    return Intl.message(
      'Connection count',
      name: 'connectionInfo',
      desc: '',
      args: [],
    );
  }

  /// `Please enter an integer greater than 0`
  String get positiveIntegerTip {
    return Intl.message(
      'Please enter an integer greater than 0',
      name: 'positiveIntegerTip',
      desc: '',
      args: [],
    );
  }

  /// `Capture system DNS`
  String get captureDns {
    return Intl.message(
      'Capture system DNS',
      name: 'captureDns',
      desc: '',
      args: [],
    );
  }

  /// `Redirect all system DNS queries to the internal DNS module`
  String get captureDnsDesc {
    return Intl.message(
      'Redirect all system DNS queries to the internal DNS module',
      name: 'captureDnsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to clear the selected data?`
  String get confirmClearSelectedData {
    return Intl.message(
      'Are you sure you want to clear the selected data?',
      name: 'confirmClearSelectedData',
      desc: '',
      args: [],
    );
  }

  /// `All data`
  String get allData {
    return Intl.message('All data', name: 'allData', desc: '', args: []);
  }

  /// `Application settings`
  String get resetSettingsData {
    return Intl.message(
      'Application settings',
      name: 'resetSettingsData',
      desc: '',
      args: [],
    );
  }

  /// `Profiles and scripts`
  String get resetProfilesAndScripts {
    return Intl.message(
      'Profiles and scripts',
      name: 'resetProfilesAndScripts',
      desc: '',
      args: [],
    );
  }

  /// `Close all`
  String get closeAll {
    return Intl.message('Close all', name: 'closeAll', desc: '', args: []);
  }

  /// `Always on`
  String get alwaysOn {
    return Intl.message('Always on', name: 'alwaysOn', desc: '', args: []);
  }

  /// `Keep VPN connected under any network conditions`
  String get alwaysOnDesc {
    return Intl.message(
      'Keep VPN connected under any network conditions',
      name: 'alwaysOnDesc',
      desc: '',
      args: [],
    );
  }

  /// `Unauthorized`
  String get unauthorized {
    return Intl.message(
      'Unauthorized',
      name: 'unauthorized',
      desc: '',
      args: [],
    );
  }

  /// `Network extension`
  String get networkExtension {
    return Intl.message(
      'Network extension',
      name: 'networkExtension',
      desc: '',
      args: [],
    );
  }

  /// `Include all networks`
  String get includeAllNetworks {
    return Intl.message(
      'Include all networks',
      name: 'includeAllNetworks',
      desc: '',
      args: [],
    );
  }

  /// `Route all network traffic through the tunnel, including local and cellular services`
  String get includeAllNetworksDesc {
    return Intl.message(
      'Route all network traffic through the tunnel, including local and cellular services',
      name: 'includeAllNetworksDesc',
      desc: '',
      args: [],
    );
  }

  /// `Exclude local networks`
  String get excludeLocalNetworks {
    return Intl.message(
      'Exclude local networks',
      name: 'excludeLocalNetworks',
      desc: '',
      args: [],
    );
  }

  /// `Allow direct access to devices on the local network`
  String get excludeLocalNetworksDesc {
    return Intl.message(
      'Allow direct access to devices on the local network',
      name: 'excludeLocalNetworksDesc',
      desc: '',
      args: [],
    );
  }

  /// `Exclude APNs`
  String get excludeAPNs {
    return Intl.message(
      'Exclude APNs',
      name: 'excludeAPNs',
      desc: '',
      args: [],
    );
  }

  /// `Allow Apple Push Notification traffic to bypass the tunnel`
  String get excludeAPNsDesc {
    return Intl.message(
      'Allow Apple Push Notification traffic to bypass the tunnel',
      name: 'excludeAPNsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Exclude cellular services`
  String get excludeCellularServices {
    return Intl.message(
      'Exclude cellular services',
      name: 'excludeCellularServices',
      desc: '',
      args: [],
    );
  }

  /// `Allow cellular service traffic such as Wi-Fi Calling to bypass the tunnel`
  String get excludeCellularServicesDesc {
    return Intl.message(
      'Allow cellular service traffic such as Wi-Fi Calling to bypass the tunnel',
      name: 'excludeCellularServicesDesc',
      desc: '',
      args: [],
    );
  }

  /// `Enforce routes`
  String get enforceRoutes {
    return Intl.message(
      'Enforce routes',
      name: 'enforceRoutes',
      desc: '',
      args: [],
    );
  }

  /// `Ensure traffic is routed through the tunnel even when more specific routes exist`
  String get enforceRoutesDesc {
    return Intl.message(
      'Ensure traffic is routed through the tunnel even when more specific routes exist',
      name: 'enforceRoutesDesc',
      desc: '',
      args: [],
    );
  }

  /// `Exclude device communication`
  String get excludeDeviceCommunication {
    return Intl.message(
      'Exclude device communication',
      name: 'excludeDeviceCommunication',
      desc: '',
      args: [],
    );
  }

  /// `Allow device-to-device traffic such as AirDrop and AirPlay to bypass the tunnel`
  String get excludeDeviceCommunicationDesc {
    return Intl.message(
      'Allow device-to-device traffic such as AirDrop and AirPlay to bypass the tunnel',
      name: 'excludeDeviceCommunicationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Hide timeout`
  String get hideUnavailable {
    return Intl.message(
      'Hide timeout',
      name: 'hideUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Show timeout`
  String get showUnavailable {
    return Intl.message(
      'Show timeout',
      name: 'showUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Show hidden`
  String get showHiddenGroups {
    return Intl.message(
      'Show hidden',
      name: 'showHiddenGroups',
      desc: '',
      args: [],
    );
  }

  /// `Restore hidden`
  String get restoreHiddenGroups {
    return Intl.message(
      'Restore hidden',
      name: 'restoreHiddenGroups',
      desc: '',
      args: [],
    );
  }

  /// `Nodes`
  String get nodes {
    return Intl.message('Nodes', name: 'nodes', desc: '', args: []);
  }

  /// `Network ID`
  String get networkId {
    return Intl.message('Network ID', name: 'networkId', desc: '', args: []);
  }

  /// `Role`
  String get role {
    return Intl.message('Role', name: 'role', desc: '', args: []);
  }

  /// `Version`
  String get version {
    return Intl.message('Version', name: 'version', desc: '', args: []);
  }

  /// `Endpoints`
  String get endpoints {
    return Intl.message('Endpoints', name: 'endpoints', desc: '', args: []);
  }

  /// `Online`
  String get online {
    return Intl.message('Online', name: 'online', desc: '', args: []);
  }

  /// `Offline`
  String get offline {
    return Intl.message('Offline', name: 'offline', desc: '', args: []);
  }

  /// `Routes`
  String get routes {
    return Intl.message('Routes', name: 'routes', desc: '', args: []);
  }

  /// `Access denied`
  String get accessDenied {
    return Intl.message(
      'Access denied',
      name: 'accessDenied',
      desc: '',
      args: [],
    );
  }

  /// `Network not found`
  String get networkNotFound {
    return Intl.message(
      'Network not found',
      name: 'networkNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Relayed`
  String get relayed {
    return Intl.message('Relayed', name: 'relayed', desc: '', args: []);
  }

  /// `Sign in`
  String get signIn {
    return Intl.message('Sign in', name: 'signIn', desc: '', args: []);
  }

  /// `Signed in`
  String get signedIn {
    return Intl.message('Signed in', name: 'signedIn', desc: '', args: []);
  }

  /// `Sign out`
  String get signOut {
    return Intl.message('Sign out', name: 'signOut', desc: '', args: []);
  }

  /// `Sign-in required`
  String get needsLogin {
    return Intl.message(
      'Sign-in required',
      name: 'needsLogin',
      desc: '',
      args: [],
    );
  }

  /// `Uninitialized`
  String get uninitialized {
    return Intl.message(
      'Uninitialized',
      name: 'uninitialized',
      desc: '',
      args: [],
    );
  }

  /// `Stopped`
  String get stopped {
    return Intl.message('Stopped', name: 'stopped', desc: '', args: []);
  }

  /// `Initialize`
  String get initialize {
    return Intl.message('Initialize', name: 'initialize', desc: '', args: []);
  }

  /// `Exit node`
  String get tailscaleExitNode {
    return Intl.message(
      'Exit node',
      name: 'tailscaleExitNode',
      desc: '',
      args: [],
    );
  }

  /// `Exit node available`
  String get tailscaleExitNodeAvailable {
    return Intl.message(
      'Exit node available',
      name: 'tailscaleExitNodeAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Key expired`
  String get tailscaleKeyExpired {
    return Intl.message(
      'Key expired',
      name: 'tailscaleKeyExpired',
      desc: '',
      args: [],
    );
  }

  /// `DNS name`
  String get tailscaleDnsName {
    return Intl.message(
      'DNS name',
      name: 'tailscaleDnsName',
      desc: '',
      args: [],
    );
  }

  /// `Key expiry`
  String get tailscaleKeyExpiry {
    return Intl.message(
      'Key expiry',
      name: 'tailscaleKeyExpiry',
      desc: '',
      args: [],
    );
  }

  /// `Last seen`
  String get tailscaleLastSeen {
    return Intl.message(
      'Last seen',
      name: 'tailscaleLastSeen',
      desc: '',
      args: [],
    );
  }

  /// `Active`
  String get tailscaleActive {
    return Intl.message('Active', name: 'tailscaleActive', desc: '', args: []);
  }

  /// `Node key`
  String get tailscaleNodeKey {
    return Intl.message(
      'Node key',
      name: 'tailscaleNodeKey',
      desc: '',
      args: [],
    );
  }

  /// `Tags`
  String get tailscaleTags {
    return Intl.message('Tags', name: 'tailscaleTags', desc: '', args: []);
  }

  /// `Subnets`
  String get tailscaleSubnets {
    return Intl.message(
      'Subnets',
      name: 'tailscaleSubnets',
      desc: '',
      args: [],
    );
  }

  /// `Endpoints`
  String get tailscaleEndpoints {
    return Intl.message(
      'Endpoints',
      name: 'tailscaleEndpoints',
      desc: '',
      args: [],
    );
  }

  /// `Current endpoint`
  String get tailscaleCurrentEndpoint {
    return Intl.message(
      'Current endpoint',
      name: 'tailscaleCurrentEndpoint',
      desc: '',
      args: [],
    );
  }

  /// `DERP relay`
  String get tailscaleRelay {
    return Intl.message(
      'DERP relay',
      name: 'tailscaleRelay',
      desc: '',
      args: [],
    );
  }

  /// `Last handshake`
  String get tailscaleLastHandshake {
    return Intl.message(
      'Last handshake',
      name: 'tailscaleLastHandshake',
      desc: '',
      args: [],
    );
  }

  /// `Health`
  String get tailscaleHealth {
    return Intl.message('Health', name: 'tailscaleHealth', desc: '', args: []);
  }

  /// `Health warnings`
  String get tailscaleHealthWarnings {
    return Intl.message(
      'Health warnings',
      name: 'tailscaleHealthWarnings',
      desc: '',
      args: [],
    );
  }

  /// `Device approval required`
  String get tailscaleNeedsMachineAuth {
    return Intl.message(
      'Device approval required',
      name: 'tailscaleNeedsMachineAuth',
      desc: '',
      args: [],
    );
  }

  /// `Networking`
  String get networking {
    return Intl.message('Networking', name: 'networking', desc: '', args: []);
  }

  /// `Error`
  String get networkingError {
    return Intl.message('Error', name: 'networkingError', desc: '', args: []);
  }

  /// `View status of P2P networks`
  String get networkingDesc {
    return Intl.message(
      'View status of P2P networks',
      name: 'networkingDesc',
      desc: '',
      args: [],
    );
  }

  /// `No P2P outbound in the current configuration`
  String get networkingNoOutbounds {
    return Intl.message(
      'No P2P outbound in the current configuration',
      name: 'networkingNoOutbounds',
      desc: '',
      args: [],
    );
  }

  /// `Peer ID`
  String get easyTierPeerId {
    return Intl.message('Peer ID', name: 'easyTierPeerId', desc: '', args: []);
  }

  /// `Instance ID`
  String get easyTierInstanceId {
    return Intl.message(
      'Instance ID',
      name: 'easyTierInstanceId',
      desc: '',
      args: [],
    );
  }

  /// `DNS zone`
  String get easyTierDnsZone {
    return Intl.message(
      'DNS zone',
      name: 'easyTierDnsZone',
      desc: '',
      args: [],
    );
  }

  /// `Next-hop peer ID`
  String get easyTierNextHop {
    return Intl.message(
      'Next-hop peer ID',
      name: 'easyTierNextHop',
      desc: '',
      args: [],
    );
  }

  /// `Route cost`
  String get easyTierRouteCost {
    return Intl.message(
      'Route cost',
      name: 'easyTierRouteCost',
      desc: '',
      args: [],
    );
  }

  /// `Transport protocol`
  String get easyTierProtocol {
    return Intl.message(
      'Transport protocol',
      name: 'easyTierProtocol',
      desc: '',
      args: [],
    );
  }

  /// `Local endpoint`
  String get easyTierLocalEndpoint {
    return Intl.message(
      'Local endpoint',
      name: 'easyTierLocalEndpoint',
      desc: '',
      args: [],
    );
  }

  /// `Remote endpoint`
  String get easyTierRemoteEndpoint {
    return Intl.message(
      'Remote endpoint',
      name: 'easyTierRemoteEndpoint',
      desc: '',
      args: [],
    );
  }

  /// `Packet loss`
  String get easyTierLossRate {
    return Intl.message(
      'Packet loss',
      name: 'easyTierLossRate',
      desc: '',
      args: [],
    );
  }

  /// `Received packets`
  String get easyTierRxPackets {
    return Intl.message(
      'Received packets',
      name: 'easyTierRxPackets',
      desc: '',
      args: [],
    );
  }

  /// `Sent packets`
  String get easyTierTxPackets {
    return Intl.message(
      'Sent packets',
      name: 'easyTierTxPackets',
      desc: '',
      args: [],
    );
  }

  /// `Listeners`
  String get easyTierListeners {
    return Intl.message(
      'Listeners',
      name: 'easyTierListeners',
      desc: '',
      args: [],
    );
  }

  /// `Minimum direct latency`
  String get easyTierMinDirectLatency {
    return Intl.message(
      'Minimum direct latency',
      name: 'easyTierMinDirectLatency',
      desc: '',
      args: [],
    );
  }

  /// `Connection latency`
  String get easyTierConnectionLatency {
    return Intl.message(
      'Connection latency',
      name: 'easyTierConnectionLatency',
      desc: '',
      args: [],
    );
  }

  /// `Path latency (hop-count first)`
  String get easyTierPathLatency {
    return Intl.message(
      'Path latency (hop-count first)',
      name: 'easyTierPathLatency',
      desc: '',
      args: [],
    );
  }

  /// `Path latency (latency first)`
  String get easyTierLatencyFirstPathLatency {
    return Intl.message(
      'Path latency (latency first)',
      name: 'easyTierLatencyFirstPathLatency',
      desc: '',
      args: [],
    );
  }

  /// `Public server`
  String get easyTierPublicServer {
    return Intl.message(
      'Public server',
      name: 'easyTierPublicServer',
      desc: '',
      args: [],
    );
  }

  /// `Feature flags`
  String get easyTierFeatureFlags {
    return Intl.message(
      'Feature flags',
      name: 'easyTierFeatureFlags',
      desc: '',
      args: [],
    );
  }

  /// `Enable RecvMsgX`
  String get recvMsgX {
    return Intl.message(
      'Enable RecvMsgX',
      name: 'recvMsgX',
      desc: '',
      args: [],
    );
  }

  /// `Receive packets in batches on Darwin`
  String get recvMsgXDesc {
    return Intl.message(
      'Receive packets in batches on Darwin',
      name: 'recvMsgXDesc',
      desc: '',
      args: [],
    );
  }

  /// `Enable SendMsgX`
  String get sendMsgX {
    return Intl.message(
      'Enable SendMsgX',
      name: 'sendMsgX',
      desc: '',
      args: [],
    );
  }

  /// `Send packets in batches on Darwin`
  String get sendMsgXDesc {
    return Intl.message(
      'Send packets in batches on Darwin',
      name: 'sendMsgXDesc',
      desc: '',
      args: [],
    );
  }

  /// `Heap objects`
  String get memoryHeapObjects {
    return Intl.message(
      'Heap objects',
      name: 'memoryHeapObjects',
      desc: '',
      args: [],
    );
  }

  /// `Unused heap spans`
  String get memoryHeapUnused {
    return Intl.message(
      'Unused heap spans',
      name: 'memoryHeapUnused',
      desc: '',
      args: [],
    );
  }

  /// `Retained idle heap`
  String get memoryHeapIdle {
    return Intl.message(
      'Retained idle heap',
      name: 'memoryHeapIdle',
      desc: '',
      args: [],
    );
  }

  /// `Returned to OS`
  String get memoryHeapReleased {
    return Intl.message(
      'Returned to OS',
      name: 'memoryHeapReleased',
      desc: '',
      args: [],
    );
  }

  /// `Stacks`
  String get memoryStacks {
    return Intl.message('Stacks', name: 'memoryStacks', desc: '', args: []);
  }

  /// `Runtime metadata`
  String get memoryMetadata {
    return Intl.message(
      'Runtime metadata',
      name: 'memoryMetadata',
      desc: '',
      args: [],
    );
  }

  /// `GC metadata`
  String get memoryGC {
    return Intl.message('GC metadata', name: 'memoryGC', desc: '', args: []);
  }

  /// `Other runtime memory`
  String get memoryOther {
    return Intl.message(
      'Other runtime memory',
      name: 'memoryOther',
      desc: '',
      args: [],
    );
  }

  /// `Go memory usage`
  String get memoryTotal {
    return Intl.message(
      'Go memory usage',
      name: 'memoryTotal',
      desc: '',
      args: [],
    );
  }

  /// `Clean up`
  String get memoryCleanup {
    return Intl.message('Clean up', name: 'memoryCleanup', desc: '', args: []);
  }

  /// `Unable to read memory. Retrying…`
  String get memoryReadFailed {
    return Intl.message(
      'Unable to read memory. Retrying…',
      name: 'memoryReadFailed',
      desc: '',
      args: [],
    );
  }

  /// `Memory footprint`
  String get memoryFootprint {
    return Intl.message(
      'Memory footprint',
      name: 'memoryFootprint',
      desc: '',
      args: [],
    );
  }

  /// `App memory`
  String get memoryApp {
    return Intl.message('App memory', name: 'memoryApp', desc: '', args: []);
  }

  /// `View rules and matching statistics`
  String get rulesDesc {
    return Intl.message(
      'View rules and matching statistics',
      name: 'rulesDesc',
      desc: '',
      args: [],
    );
  }

  /// `Enabled`
  String get ruleEnabled {
    return Intl.message('Enabled', name: 'ruleEnabled', desc: '', args: []);
  }

  /// `Disabled`
  String get ruleDisabled {
    return Intl.message('Disabled', name: 'ruleDisabled', desc: '', args: []);
  }

  /// `Hits`
  String get ruleHits {
    return Intl.message('Hits', name: 'ruleHits', desc: '', args: []);
  }

  /// `Misses`
  String get ruleMisses {
    return Intl.message('Misses', name: 'ruleMisses', desc: '', args: []);
  }

  /// `Last hit`
  String get ruleLastHit {
    return Intl.message('Last hit', name: 'ruleLastHit', desc: '', args: []);
  }

  /// `Last miss`
  String get ruleLastMiss {
    return Intl.message('Last miss', name: 'ruleLastMiss', desc: '', args: []);
  }

  /// `Rule type`
  String get ruleType {
    return Intl.message('Rule type', name: 'ruleType', desc: '', args: []);
  }

  /// `Could not change the rule. The configuration may have changed; refresh and try again.`
  String get ruleUpdateFailed {
    return Intl.message(
      'Could not change the rule. The configuration may have changed; refresh and try again.',
      name: 'ruleUpdateFailed',
      desc: '',
      args: [],
    );
  }

  /// `Enter your password for sudo`
  String get sudoPasswordTitle {
    return Intl.message(
      'Enter your password for sudo',
      name: 'sudoPasswordTitle',
      desc: '',
      args: [],
    );
  }

  /// `Proxy provider`
  String get proxyProvider {
    return Intl.message(
      'Proxy provider',
      name: 'proxyProvider',
      desc: '',
      args: [],
    );
  }

  /// `Routing mark`
  String get routingMark {
    return Intl.message(
      'Routing mark',
      name: 'routingMark',
      desc: '',
      args: [],
    );
  }

  /// `Features`
  String get features {
    return Intl.message('Features', name: 'features', desc: '', args: []);
  }

  /// `Advanced TUN`
  String get tunAdvanced {
    return Intl.message(
      'Advanced TUN',
      name: 'tunAdvanced',
      desc: '',
      args: [],
    );
  }

  /// `Override the profile's TUN options; unset items follow the profile`
  String get tunAdvancedDesc {
    return Intl.message(
      'Override the profile\'s TUN options; unset items follow the profile',
      name: 'tunAdvancedDesc',
      desc: '',
      args: [],
    );
  }

  /// `Filter`
  String get tunFilter {
    return Intl.message('Filter', name: 'tunFilter', desc: '', args: []);
  }

  /// `Configure system routes automatically; traffic does not enter TUN when off`
  String get tunAutoRouteDesc {
    return Intl.message(
      'Configure system routes automatically; traffic does not enter TUN when off',
      name: 'tunAutoRouteDesc',
      desc: '',
      args: [],
    );
  }

  /// `TUN device name`
  String get tunDevice {
    return Intl.message(
      'TUN device name',
      name: 'tunDevice',
      desc: '',
      args: [],
    );
  }

  /// `Auto route`
  String get tunAutoRoute {
    return Intl.message('Auto route', name: 'tunAutoRoute', desc: '', args: []);
  }

  /// `Use address:port, e.g. any:53 or 8.8.8.8:53`
  String get tunDnsHijackFormatTip {
    return Intl.message(
      'Use address:port, e.g. any:53 or 8.8.8.8:53',
      name: 'tunDnsHijackFormatTip',
      desc: '',
      args: [],
    );
  }

  /// `Auto detect interface`
  String get tunAutoDetectInterface {
    return Intl.message(
      'Auto detect interface',
      name: 'tunAutoDetectInterface',
      desc: '',
      args: [],
    );
  }

  /// `GSO max size`
  String get tunGsoMaxSize {
    return Intl.message(
      'GSO max size',
      name: 'tunGsoMaxSize',
      desc: '',
      args: [],
    );
  }

  /// `Multi-queue`
  String get tunMultiQueue {
    return Intl.message(
      'Multi-queue',
      name: 'tunMultiQueue',
      desc: '',
      args: [],
    );
  }

  /// `IPv6 address`
  String get tunInet6Address {
    return Intl.message(
      'IPv6 address',
      name: 'tunInet6Address',
      desc: '',
      args: [],
    );
  }

  /// `Loopback address`
  String get tunLoopbackAddress {
    return Intl.message(
      'Loopback address',
      name: 'tunLoopbackAddress',
      desc: '',
      args: [],
    );
  }

  /// `Route exclude address`
  String get tunRouteExcludeAddress {
    return Intl.message(
      'Route exclude address',
      name: 'tunRouteExcludeAddress',
      desc: '',
      args: [],
    );
  }

  /// `Route address rule sets`
  String get tunRouteAddressSet {
    return Intl.message(
      'Route address rule sets',
      name: 'tunRouteAddressSet',
      desc: '',
      args: [],
    );
  }

  /// `Route exclude address rule sets`
  String get tunRouteExcludeAddressSet {
    return Intl.message(
      'Route exclude address rule sets',
      name: 'tunRouteExcludeAddressSet',
      desc: '',
      args: [],
    );
  }

  /// `Auto redirect`
  String get tunAutoRedirect {
    return Intl.message(
      'Auto redirect',
      name: 'tunAutoRedirect',
      desc: '',
      args: [],
    );
  }

  /// `Auto redirect input mark`
  String get tunAutoRedirectInputMark {
    return Intl.message(
      'Auto redirect input mark',
      name: 'tunAutoRedirectInputMark',
      desc: '',
      args: [],
    );
  }

  /// `Auto redirect output mark`
  String get tunAutoRedirectOutputMark {
    return Intl.message(
      'Auto redirect output mark',
      name: 'tunAutoRedirectOutputMark',
      desc: '',
      args: [],
    );
  }

  /// `Auto redirect fallback rule index`
  String get tunAutoRedirectFallbackRuleIndex {
    return Intl.message(
      'Auto redirect fallback rule index',
      name: 'tunAutoRedirectFallbackRuleIndex',
      desc: '',
      args: [],
    );
  }

  /// `iproute2 table index`
  String get tunIproute2TableIndex {
    return Intl.message(
      'iproute2 table index',
      name: 'tunIproute2TableIndex',
      desc: '',
      args: [],
    );
  }

  /// `iproute2 rule index`
  String get tunIproute2RuleIndex {
    return Intl.message(
      'iproute2 rule index',
      name: 'tunIproute2RuleIndex',
      desc: '',
      args: [],
    );
  }

  /// `Include interfaces`
  String get tunIncludeInterface {
    return Intl.message(
      'Include interfaces',
      name: 'tunIncludeInterface',
      desc: '',
      args: [],
    );
  }

  /// `Exclude interfaces`
  String get tunExcludeInterface {
    return Intl.message(
      'Exclude interfaces',
      name: 'tunExcludeInterface',
      desc: '',
      args: [],
    );
  }

  /// `Include UIDs`
  String get tunIncludeUid {
    return Intl.message(
      'Include UIDs',
      name: 'tunIncludeUid',
      desc: '',
      args: [],
    );
  }

  /// `Include UID ranges`
  String get tunIncludeUidRange {
    return Intl.message(
      'Include UID ranges',
      name: 'tunIncludeUidRange',
      desc: '',
      args: [],
    );
  }

  /// `Exclude UIDs`
  String get tunExcludeUid {
    return Intl.message(
      'Exclude UIDs',
      name: 'tunExcludeUid',
      desc: '',
      args: [],
    );
  }

  /// `Exclude UID ranges`
  String get tunExcludeUidRange {
    return Intl.message(
      'Exclude UID ranges',
      name: 'tunExcludeUidRange',
      desc: '',
      args: [],
    );
  }

  /// `Exclude source ports`
  String get tunExcludeSrcPort {
    return Intl.message(
      'Exclude source ports',
      name: 'tunExcludeSrcPort',
      desc: '',
      args: [],
    );
  }

  /// `Exclude source port ranges`
  String get tunExcludeSrcPortRange {
    return Intl.message(
      'Exclude source port ranges',
      name: 'tunExcludeSrcPortRange',
      desc: '',
      args: [],
    );
  }

  /// `Exclude destination ports`
  String get tunExcludeDstPort {
    return Intl.message(
      'Exclude destination ports',
      name: 'tunExcludeDstPort',
      desc: '',
      args: [],
    );
  }

  /// `Exclude destination port ranges`
  String get tunExcludeDstPortRange {
    return Intl.message(
      'Exclude destination port ranges',
      name: 'tunExcludeDstPortRange',
      desc: '',
      args: [],
    );
  }

  /// `Include MAC addresses`
  String get tunIncludeMacAddress {
    return Intl.message(
      'Include MAC addresses',
      name: 'tunIncludeMacAddress',
      desc: '',
      args: [],
    );
  }

  /// `Exclude MAC addresses`
  String get tunExcludeMacAddress {
    return Intl.message(
      'Exclude MAC addresses',
      name: 'tunExcludeMacAddress',
      desc: '',
      args: [],
    );
  }

  /// `UDP timeout`
  String get tunUdpTimeout {
    return Intl.message(
      'UDP timeout',
      name: 'tunUdpTimeout',
      desc: '',
      args: [],
    );
  }

  /// `ICMP timeout`
  String get tunIcmpTimeout {
    return Intl.message(
      'ICMP timeout',
      name: 'tunIcmpTimeout',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ja'),
      Locale.fromSubtags(languageCode: 'ru'),
      Locale.fromSubtags(languageCode: 'zh', countryCode: 'CN'),
      Locale.fromSubtags(languageCode: 'zh', countryCode: 'TW'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<AppLocalizations> load(Locale locale) => AppLocalizations.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
