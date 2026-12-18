import 'package:fl_clash/core/controller.dart';
import 'package:fl_clash/core/interface.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/views.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/test_app.dart';

class _MockCoreHandler extends Mock implements CoreHandlerInterface {}

void main() {
  const logCount = 200;

  late ProviderContainer container;

  List<Log> seedLogs() => List.generate(
    logCount,
    (i) => Log(payload: 'log $i', dateTime: '2024-01-01 12:00:$i'),
  );

  Future<void> pumpLogsView(
    WidgetTester tester, {
    bool seedBeforeMount = false,
  }) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    container = ProviderContainer(
      overrides: [
        patchClashConfigProvider.overrideWithValue(
          const PatchClashConfig(logLevel: LogLevel.debug),
        ),
      ],
    );
    addTearDown(container.dispose);
    globalState.container = container;
    final notifier = container.read(logsProvider.notifier);
    if (seedBeforeMount) {
      for (final log in seedLogs()) {
        notifier.add(log);
      }
    }

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const TestApp(child: LogsView()),
      ),
    );
    if (!seedBeforeMount) {
      for (final log in seedLogs()) {
        notifier.add(log);
      }
    }
    await tester.pump(const Duration(milliseconds: 301));
    await tester.pumpAndSettle();
  }

  const hintKey = ValueKey('scrollbarHintPill');

  Finder hintFinder() => find.byKey(hintKey);

  for (final group in ['Source', 'Level']) {
    testWidgets('$group filters support live multi-selection and deselection', (
      tester,
    ) async {
      await pumpLogsView(tester, seedBeforeMount: true);
      final options = group == 'Source' ? ['APP', 'CORE'] : ['INFO', 'ERROR'];
      final menu = find.byType(CommonPopupMenu);
      Finder option(String label) =>
          find.descendant(of: menu, matching: find.text(label));
      final checks = find.descendant(
        of: menu,
        matching: find.byIcon(Symbols.check),
      );

      await tester.tap(find.byIcon(Symbols.filter_alt));
      await tester.pumpAndSettle();
      await tester.tap(option(group));
      await tester.pumpAndSettle();
      expect(checks, findsNothing);

      for (var i = 0; i < options.length; i++) {
        await tester.tap(option(options[i]));
        await tester.pumpAndSettle();
        expect(menu, findsOneWidget);
        expect(option(options[i]), findsOneWidget);
        expect(checks, findsNWidgets(i + 1));
      }

      await tester.tap(option(options.first));
      await tester.pumpAndSettle();
      expect(checks, findsOneWidget);
      expect(find.text('log 199'), findsNothing);

      await tester.tap(option(options.last));
      await tester.pumpAndSettle();
      expect(menu, findsOneWidget);
      expect(checks, findsNothing);
      expect(find.text('log 199'), findsOneWidget);

      await tester.tapAt(const Offset(10, 900));
      await tester.pumpAndSettle();
      expect(menu, findsNothing);
    });
  }

  testWidgets('opens stored logs at the newest entry', (tester) async {
    await pumpLogsView(tester, seedBeforeMount: true);

    expect(find.text('log 199'), findsOneWidget);
    expect(find.text('log 0'), findsNothing);
  });

  testWidgets('dragging the list floats the time hint next to the scrollbar', (
    tester,
  ) async {
    await pumpLogsView(tester);
    expect(hintFinder(), findsNothing);

    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(Scrollable).first),
    );
    await gesture.moveBy(const Offset(0, -400));
    await tester.pump();
    await gesture.moveBy(const Offset(0, 400));
    await tester.pump();

    expect(hintFinder(), findsOneWidget);
    final label = tester.widget<Text>(
      find.descendant(of: find.byKey(hintKey), matching: find.byType(Text)),
    );
    expect(seedLogs().map((log) => log.dateTime), contains(label.data));

    final scrollableRect = tester.getRect(find.byType(Scrollable).first);
    // The hint is pinned to the scrollbar thumb. Material's minimum thumb
    // length is 48, so at the newest end the thumb center rests 24px below
    // the track's top edge.
    expect(
      tester.getCenter(find.byKey(hintKey)).dy,
      closeTo(scrollableRect.top + 24, 6),
    );

    for (var i = 0; i < 25; i++) {
      await gesture.moveBy(const Offset(0, -2000));
      await tester.pump();
    }
    // Near the oldest end the pill bottom-aligns above the FAB zone
    // (56px FAB + 16px margin) with an 8px gap instead of following
    // the thumb into it.
    expect(
      tester.getRect(find.byKey(hintKey)).bottom,
      closeTo(scrollableRect.bottom - 72 - 8, 2),
    );

    await gesture.up();
    // The pill outlives the gesture briefly so transient scroll ends do not
    // blink it. No pumpAndSettle here: the fling's ballistic keeps frames
    // scheduled for seconds of fake time, which would elapse straight past
    // the hide window.
    await tester.pump(const Duration(milliseconds: 100));
    expect(hintFinder(), findsOneWidget);
    for (var i = 0; i < 20 && hintFinder().evaluate().isNotEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(hintFinder(), findsNothing);
    await tester.pumpAndSettle();
  });

  testWidgets('auto scroll-to-end on new logs keeps the hint hidden', (
    tester,
  ) async {
    await pumpLogsView(tester);
    expect(hintFinder(), findsNothing);

    container
        .read(logsProvider.notifier)
        .add(const Log(payload: 'log new', dateTime: '2024-01-01 12:00:new'));
    await tester.pump(const Duration(milliseconds: 301));
    await tester.pumpAndSettle();

    expect(hintFinder(), findsNothing);
  });

  testWidgets('uses the save icon and selectable body text for log rows', (
    tester,
  ) async {
    await pumpLogsView(tester);

    expect(find.byIcon(Symbols.save), findsOneWidget);
    expect(find.byIcon(Symbols.save_as), findsNothing);
    expect(find.byType(CommonChip), findsNothing);
    final payload = tester.widget<SelectableText>(
      find.widgetWithText(SelectableText, 'log 199'),
    );
    expect(
      payload.style?.fontSize,
      Theme.of(
        tester.element(find.text('log 199')),
      ).textTheme.bodyMedium?.fontSize,
    );
  });

  group('LogListController', () {
    final logs = seedLogs();

    test('keeps trimmed logs while auto scroll is off', () {
      final controller = LogListController();
      addTearDown(controller.dispose);
      controller.setLogs(logs.sublist(0, 100));
      controller.setAutoScrollToEnd(false);

      controller.setLogs(logs.sublist(10, 110));

      expect(controller.value.logs, logs.sublist(0, 110));
    });

    test('resume replaces the retained logs and follows the end', () {
      final controller = LogListController();
      addTearDown(controller.dispose);
      controller.setLogs(logs.sublist(0, 100));
      controller.setAutoScrollToEnd(false);
      controller.setLogs(logs.sublist(10, 110));

      final latest = logs.sublist(20, 120);
      controller.resumeAutoScrollToEnd(latest);

      expect(controller.value.autoScrollToEnd, isTrue);
      expect(controller.value.logs, latest);
      controller.setLogs(logs.sublist(30, 130));
      expect(controller.value.logs, logs.sublist(30, 130));
    });
  });

  testWidgets('LogsView toggles log notifications with PageActivityScope', (
    tester,
  ) async {
    final core = _MockCoreHandler();
    when(core.startLogNotify).thenAnswer((_) async => const []);
    when(core.stopLogNotify).thenReturn(null);
    final scoped = ProviderContainer(
      overrides: [
        coreHandlerProvider.overrideWithValue(CoreController.scoped(core)),
        coreStatusProvider.overrideWithBuild((_, _) => CoreStatus.connected),
      ],
    );
    addTearDown(scoped.dispose);
    globalState.container = scoped;
    globalState.isBackground.value = false;

    Widget build(bool active) => UncontrolledProviderScope(
      container: scoped,
      child: TestApp(
        child: PageActivityScope(isActive: active, child: const LogsView()),
      ),
    );

    await tester.pumpWidget(build(false));
    verifyNever(core.startLogNotify);

    await tester.pumpWidget(build(true));
    verify(core.startLogNotify).called(1);

    await tester.pumpWidget(build(false));
    verify(core.stopLogNotify).called(1);
  });
}
