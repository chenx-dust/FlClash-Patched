import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/app.dart' hide NetworkDetection;
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/dashboard/widgets/intranet_ip.dart';
import 'package:fl_clash/views/dashboard/widgets/memory_info.dart';
import 'package:fl_clash/views/dashboard/widgets/network_detection.dart';
import 'package:fl_clash/views/dashboard/widgets/traffic_usage.dart';
import 'package:fl_clash/widgets/dialog.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/test_app.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final font = FontLoader('Roboto')
      ..addFont(rootBundle.load('assets/fonts/JetBrainsMono-Regular.ttf'));
    await font.load();
  });

  testWidgets(
    'four dashboard cards share identical header action geometry, tap targets, and tooltips',
    (tester) async {
      final originalListInterfaces = listNetworkInterfaces;
      listNetworkInterfaces = ({bool includeLoopback = false}) async => [];
      addTearDown(() => listNetworkInterfaces = originalListInterfaces);

      final container = ProviderContainer(
        overrides: [localIpProvider.overrideWithBuild((_, _) => '192.168.1.2')],
      );
      addTearDown(container.dispose);
      container.read(viewSizeProvider.notifier).value = const Size(800, 600);
      container
          .read(networkDetectionProvider.notifier)
          .value = const NetworkDetectionState(
        isLoading: false,
        ipInfo: IpInfo(ip: '1.2.3.4', countryCode: 'US'),
      );
      globalState.container = container;
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: TestApp(
            homeBuilder: (child) => Scaffold(body: child),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    width: 240,
                    child: MemoryInfo(
                      memoryReader: () async => const CoreMemoryInfo(sys: 1024),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const SizedBox(width: 240, child: NetworkDetection()),
                  const SizedBox(width: 12),
                  const SizedBox(width: 240, child: TrafficUsage()),
                  const SizedBox(width: 12),
                  const SizedBox(width: 240, child: IntranetIP()),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      final l10n = tester.element(find.byType(MemoryInfo)).appLocalizations;
      final cards = <({Type type, String title, IconData icon})>[
        (type: MemoryInfo, title: l10n.memoryInfo, icon: Symbols.info),
        (
          type: NetworkDetection,
          title: l10n.networkDetection,
          icon: Symbols.visibility,
        ),
        (type: TrafficUsage, title: l10n.trafficUsage, icon: Symbols.info),
        (type: IntranetIP, title: l10n.intranetIP, icon: Symbols.info),
      ];

      double? expectedEndOffset;
      double? expectedTopOffset;
      double? expectedIconSize;

      for (final card in cards) {
        final cardFinder = find.byType(card.type);
        final buttonFinder = find.descendant(
          of: cardFinder,
          matching: find.byType(IconButton),
        );
        expect(buttonFinder, findsOneWidget);
        final button = tester.widget<IconButton>(buttonFinder);
        expect(button.tooltip, isNotNull);
        expect(button.tooltip, isNotEmpty);

        final buttonSize = tester.getSize(buttonFinder);
        expect(buttonSize.width, greaterThanOrEqualTo(48));
        expect(buttonSize.height, greaterThanOrEqualTo(48));

        final iconFinder = find.descendant(
          of: buttonFinder,
          matching: find.byIcon(card.icon),
        );
        expect(iconFinder, findsOneWidget);
        final iconWidget = tester.widget<Icon>(iconFinder);
        expectedIconSize ??= iconWidget.size;
        expect(iconWidget.size, expectedIconSize);

        final cardRect = tester.getRect(cardFinder);
        final iconCenter = tester.getCenter(iconFinder);
        final titleCenter = tester.getCenter(
          find.descendant(of: cardFinder, matching: find.text(card.title)),
        );

        final endOffset = cardRect.right - iconCenter.dx;
        final topOffset = iconCenter.dy - cardRect.top;
        expectedEndOffset ??= endOffset;
        expectedTopOffset ??= topOffset;

        expect(endOffset, closeTo(expectedEndOffset, 0.5));
        expect(topOffset, closeTo(expectedTopOffset, 0.5));
        expect(iconCenter.dy, closeTo(titleCenter.dy, 2.0));
      }

      final eyeButton = find.descendant(
        of: find.byType(NetworkDetection),
        matching: find.byType(IconButton),
      );
      expect(container.read(networkDetectionProvider).isIpVisible, isTrue);
      await tester.tap(eyeButton);
      await tester.pump();
      expect(container.read(networkDetectionProvider).isIpVisible, isFalse);

      final intranetButton = find.descendant(
        of: find.byType(IntranetIP),
        matching: find.byType(IconButton),
      );
      await tester.tap(intranetButton);
      await tester.pumpAndSettle();
      expect(find.byType(CommonDialog), findsOneWidget);

      await tester.tap(find.text(l10n.confirm));
      await tester.pumpAndSettle();
      await tester.pumpWidget(const SizedBox.shrink());
      expect(tester.takeException(), isNull);
    },
  );

  for (final textScale in [0.8, 1.0, 1.4]) {
    testWidgets(
      'four dashboard cards render without overflow at narrow width with textScale $textScale',
      (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = textScale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

        final container = ProviderContainer(
          overrides: [
            localIpProvider.overrideWithBuild((_, _) => '192.168.1.2'),
          ],
        );
        addTearDown(container.dispose);
        container
            .read(networkDetectionProvider.notifier)
            .value = const NetworkDetectionState(
          isLoading: false,
          ipInfo: IpInfo(ip: '1.2.3.4', countryCode: 'US'),
        );
        globalState.container = container;
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: TestApp(
              homeBuilder: (child) => Scaffold(body: child),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      width: 180,
                      child: MemoryInfo(
                        memoryReader: () async =>
                            const CoreMemoryInfo(sys: 1024),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const SizedBox(width: 180, child: NetworkDetection()),
                    const SizedBox(width: 12),
                    const SizedBox(width: 180, child: TrafficUsage()),
                    const SizedBox(width: 12),
                    const SizedBox(width: 180, child: IntranetIP()),
                  ],
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        await tester.pumpWidget(const SizedBox.shrink());
        expect(tester.takeException(), isNull);
      },
    );
  }
}
