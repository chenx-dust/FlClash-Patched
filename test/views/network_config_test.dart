import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/app.dart';
import 'package:fl_clash/providers/config.dart';
import 'package:fl_clash/providers/database.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/config/network.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';
import '../helpers/test_profiles.dart';

class _ToggleCase {
  final String name;
  final Widget widget;
  final bool Function(ProviderContainer container) read;
  final bool initial;

  const _ToggleCase(this.name, this.widget, this.read, {this.initial = false});
}

final _toggleCases = <_ToggleCase>[
  _ToggleCase(
    'RecvMsgX',
    const RecvMsgXItem(),
    (c) => c.read(patchClashConfigProvider).tun.recvMsgX,
    initial: true,
  ),
  _ToggleCase(
    'SendMsgX',
    const SendMsgXItem(),
    (c) => c.read(patchClashConfigProvider).tun.sendMsgX,
    initial: true,
  ),
  _ToggleCase(
    'VPN',
    const VPNItem(),
    (c) => c.read(vpnSettingProvider).enable,
    initial: true,
  ),
  _ToggleCase(
    'TUN',
    const TUNItem(),
    (c) => c.read(patchClashConfigProvider).tun.enable,
  ),
  _ToggleCase(
    'allow bypass',
    const AllowBypassItem(),
    (c) => c.read(vpnSettingProvider).allowBypass,
    initial: true,
  ),
  _ToggleCase(
    'vpn system proxy',
    const VpnSystemProxyItem(),
    (c) => c.read(vpnSettingProvider).systemProxy,
    initial: true,
  ),
  _ToggleCase(
    'system proxy',
    const SystemProxyItem(),
    (c) => c.read(networkSettingProvider).systemProxy,
    initial: true,
  ),
  _ToggleCase('ipv6', const Ipv6Item(), (c) => c.read(vpnSettingProvider).ipv6),
  _ToggleCase(
    'dns hijacking',
    const DNSHijackingItem(),
    (c) => c.read(vpnSettingProvider).dnsHijacking,
    initial: true,
  ),
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer(
      overrides: [profilesProvider.overrideWith(TestProfiles.new)],
    );
    globalState.container = container;
    container.read(viewSizeProvider.notifier).value = const Size(1200, 1000);
  });

  tearDown(() => container.dispose());

  Future<void> pumpItem(WidgetTester tester, Widget item) async {
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: TestApp(
          child: Scaffold(body: ListView(children: [item])),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  group('toggles write to their own setting', () {
    for (final testCase in _toggleCases) {
      testWidgets('${testCase.name} flips both ways', (tester) async {
        await pumpItem(tester, testCase.widget);

        expect(testCase.read(container), testCase.initial);

        await tester.tap(find.byType(Switch));
        await tester.pumpAndSettle();
        expect(testCase.read(container), !testCase.initial);

        await tester.tap(find.byType(Switch));
        await tester.pumpAndSettle();
        expect(testCase.read(container), testCase.initial);
      });
    }
  });

  group('option pickers', () {
    testWidgets('the stack picker writes the chosen tun stack', (tester) async {
      await pumpItem(tester, const TunStackItem());
      final initial = container.read(patchClashConfigProvider).tun.stack;
      final target = TunStack.values.firstWhere((item) => item != initial);

      await tester.tap(find.byType(ListTile).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(target.name).last);
      await tester.pumpAndSettle();

      expect(container.read(patchClashConfigProvider).tun.stack, target);
    });

    testWidgets('the congestion controller picker writes the chosen value', (
      tester,
    ) async {
      await pumpItem(tester, const TunCongestionControllerItem());
      final initial = container
          .read(patchClashConfigProvider)
          .tun
          .congestionController;
      final target = TunCongestionController.values.firstWhere(
        (item) => item != initial,
      );

      await tester.tap(find.byType(ListTile).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(target.name).last);
      await tester.pumpAndSettle();

      expect(
        container.read(patchClashConfigProvider).tun.congestionController,
        target,
      );
    });

    testWidgets(
      'the congestion controller picker is hidden off the mips stack',
      (tester) async {
        container
            .read(patchClashConfigProvider.notifier)
            .update((state) => state.copyWith.tun(stack: TunStack.gvisor));

        await pumpItem(tester, const TunCongestionControllerItem());

        expect(find.byType(ListTile), findsNothing);
      },
    );

    testWidgets('the forward multicast switch toggles on the go stack', (
      tester,
    ) async {
      container
          .read(patchClashConfigProvider.notifier)
          .update((state) => state.copyWith.tun(stack: TunStack.go));

      await pumpItem(tester, const TunForwardMulticastItem());
      expect(
        container.read(patchClashConfigProvider).tun.forwardMulticast,
        isFalse,
      );

      await tester.tap(find.byType(Switch));
      await tester.pumpAndSettle();

      expect(
        container.read(patchClashConfigProvider).tun.forwardMulticast,
        isTrue,
      );
    });

    testWidgets('the forward multicast switch is hidden off the go stack', (
      tester,
    ) async {
      await pumpItem(tester, const TunForwardMulticastItem());

      expect(find.byType(ListTile), findsNothing);
    });

    testWidgets('the route mode picker writes the chosen mode', (tester) async {
      await pumpItem(tester, const RouteModeItem());
      final initial = container.read(networkSettingProvider).routeMode;
      final target = RouteMode.values.firstWhere((item) => item != initial);

      await tester.tap(find.byType(ListTile).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(_routeModeLabel(target)).last);
      await tester.pumpAndSettle();

      expect(container.read(networkSettingProvider).routeMode, target);
    });
  });

  group('outbound interface', () {
    Future<void> submit(WidgetTester tester, String text) async {
      await tester.tap(find.byType(ListTile).first);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), text);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Submit'));
      await tester.pumpAndSettle();
    }

    PatchClashConfig read() => container.read(patchClashConfigProvider);

    testWidgets('a typed name binds that interface', (tester) async {
      await pumpItem(tester, const InterfaceNameItem());

      await submit(tester, '  eth0  ');

      expect(read().interfaceNameMode, InterfaceNameMode.custom);
      expect(read().interfaceName, 'eth0');
      expect(find.text('eth0'), findsOneWidget);
    });

    testWidgets('an empty name clears the profile interface', (tester) async {
      await pumpItem(tester, const InterfaceNameItem());
      await submit(tester, 'eth0');

      await submit(tester, '');

      expect(read().interfaceNameMode, InterfaceNameMode.clear);
      expect(read().interfaceName, isEmpty);
    });

    testWidgets('a saved follow mode still reads as following the profile', (
      tester,
    ) async {
      container.listen(patchClashConfigProvider, (_, _) {});
      container
          .read(patchClashConfigProvider.notifier)
          .update(
            (state) =>
                state.copyWith(interfaceNameMode: InterfaceNameMode.follow),
          );

      await pumpItem(tester, const InterfaceNameItem());

      expect(find.text('Follow profile'), findsOneWidget);
    });
  });

  group('network options items', () {
    test('batch packet switches appear only on Apple platforms', () {
      for (final platform in ['ios', 'macos', 'android', 'linux']) {
        final items = networkOptionsItems(
          isDesktop: platform == 'macos' || platform == 'linux',
          isMacOS: platform == 'macos',
          isIOS: platform == 'ios',
        );
        final count = platform == 'ios' || platform == 'macos' ? 1 : 0;
        expect(items.whereType<RecvMsgXItem>(), hasLength(count));
        expect(items.whereType<SendMsgXItem>(), hasLength(count));
      }
    });

    test('mobile network options include the stack picker', () {
      final items = networkOptionsItems(isDesktop: false, isMacOS: false);
      expect(items.whereType<TunStackItem>(), hasLength(1));
      expect(items.whereType<TunCongestionControllerItem>(), hasLength(1));
    });

    test('forward multicast appears only when enabled for the go stack', () {
      for (final isDesktop in [true, false]) {
        final shown = networkOptionsItems(
          isDesktop: isDesktop,
          isMacOS: false,
          showForwardMulticast: true,
        );
        expect(shown.whereType<TunForwardMulticastItem>(), hasLength(1));

        final hidden = networkOptionsItems(
          isDesktop: isDesktop,
          isMacOS: false,
          showForwardMulticast: false,
        );
        expect(hidden.whereType<TunForwardMulticastItem>(), isEmpty);
      }
    });

    test('the interface name row appears only on desktop', () {
      final desktopTypes = networkOptionsItems(
        isDesktop: true,
        isMacOS: false,
      ).map((item) => item.runtimeType);
      expect(desktopTypes, contains(InterfaceNameItem));

      final androidTypes = networkOptionsItems(
        isDesktop: false,
        isMacOS: false,
      ).map((item) => item.runtimeType);
      expect(androidTypes, isNot(contains(InterfaceNameItem)));
    });
  });

  testWidgets('the WinINet <local> bypass entry is marked Windows-only', (
    tester,
  ) async {
    container
        .read(networkSettingProvider.notifier)
        .update(
          (state) => state.copyWith(
            bypassDomain: const ['localhost', windowsLocalBypass, ' <LOCAL> '],
          ),
        );
    await pumpItem(tester, const BypassDomainItem());
    final l = currentAppLocalizations;

    await tester.tap(find.text(l.bypassDomain));
    await tester.pumpAndSettle();

    expect(find.text(windowsLocalBypass), findsOneWidget);
    expect(find.text(l.bypassLocalWindowsOnly), findsNWidgets(2));
  });

  testWidgets('resetting network config restores platform bypass defaults', (
    tester,
  ) async {
    container.listen(networkSettingProvider, (_, _) {});
    container
        .read(networkSettingProvider.notifier)
        .update(
          (state) => state.copyWith(
            bypassDomain: const ['example.com'],
            appendSystemDns: true,
          ),
        );
    await pumpItem(tester, const NetworkResetButton());
    final l = currentAppLocalizations;

    await tester.tap(find.byTooltip(l.reset));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l.confirm));
    await tester.pumpAndSettle();

    final state = container.read(networkSettingProvider);
    expect(state.bypassDomain, platformDefaultBypassDomain);
    expect(state.appendSystemDns, true);
  });

  group('route address visibility', () {
    testWidgets('is hidden while bypassing private addresses', (tester) async {
      container
          .read(networkSettingProvider.notifier)
          .update(
            (state) => state.copyWith(routeMode: RouteMode.bypassPrivate),
          );

      await pumpItem(tester, const RouteAddressItem());

      expect(find.byType(ListTile), findsNothing);
    });

    testWidgets('is shown for every other route mode', (tester) async {
      container
          .read(networkSettingProvider.notifier)
          .update((state) => state.copyWith(routeMode: RouteMode.config));

      await pumpItem(tester, const RouteAddressItem());

      expect(find.byType(ListTile), findsOneWidget);
    });
  });
}

String _routeModeLabel(RouteMode mode) {
  return switch (mode) {
    RouteMode.config => 'Use config',
    RouteMode.bypassPrivate => 'Bypass private addresses',
  };
}
