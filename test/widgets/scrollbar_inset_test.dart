import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/widgets/inherited.dart';
import 'package:fl_clash/widgets/scroll.dart';
import 'package:fl_clash/widgets/sheet.dart';
import 'package:fl_clash/widgets/text.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/test_app.dart';

Widget _list() {
  return ListView.builder(
    itemCount: 100,
    itemBuilder: (_, index) => SizedBox(height: 40, child: Text('$index')),
  );
}

final _desktop = TargetPlatformVariant.only(TargetPlatform.macOS);
const _everyPlatform = TargetPlatformVariant({
  TargetPlatform.macOS,
  TargetPlatform.android,
});

void main() {
  testWidgets(
    'a padded scroll bar insets its own track only',
    variant: _desktop,
    (tester) async {
      const viewPadding = EdgeInsets.only(top: 20, bottom: 8);
      late EdgeInsets childPadding;

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(padding: viewPadding),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: CommonScrollBar(
              controller: ScrollController(),
              padding: const EdgeInsets.only(top: sheetAppBarHeight),
              child: Builder(
                builder: (context) {
                  childPadding = MediaQuery.paddingOf(context);
                  return _list();
                },
              ),
            ),
          ),
        ),
      );

      final scrollBarContext = tester.element(find.byType(Scrollbar).first);
      expect(
        MediaQuery.paddingOf(scrollBarContext),
        viewPadding.copyWith(top: viewPadding.top + sheetAppBarHeight),
      );
      expect(childPadding, viewPadding);
    },
  );

  testWidgets(
    'a transparent tool bar keeps the scroll bar below the header',
    variant: _everyPlatform,
    (tester) async {
      await tester.pumpWidget(
        TestApp(
          child: SheetProvider(
            type: SheetType.bottomSheet,
            child: AdaptiveSheetScaffold(
              title: 'title',
              sheetTransparentToolBar: true,
              body: _list(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final scrollBar = tester.widget<CommonScrollBar>(
        find.byType(CommonScrollBar),
      );
      expect(scrollBar.padding, const EdgeInsets.only(top: sheetAppBarHeight));
    },
  );

  testWidgets(
    'an opaque tool bar shows the scroll bar without an inset',
    variant: _everyPlatform,
    (tester) async {
      await tester.pumpWidget(
        TestApp(
          child: SheetProvider(
            type: SheetType.bottomSheet,
            child: AdaptiveSheetScaffold(title: 'title', body: _list()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final scrollBar = tester.widget<CommonScrollBar>(
        find.byType(CommonScrollBar),
      );
      expect(scrollBar.padding, EdgeInsets.zero);
    },
  );

  testWidgets('the hint follows a forward scrollbar thumb', (tester) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      TestApp(
        child: SizedBox(
          width: 300,
          height: 400,
          child: FloatingScrollbar(
            controller: controller,
            hintBuilder: (_) => 'line',
            child: ListView.builder(
              controller: controller,
              itemCount: 100,
              itemBuilder: (_, index) =>
                  SizedBox(height: 40, child: Text('$index')),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(Scrollable)),
    );
    await gesture.moveBy(const Offset(0, -400));
    await tester.pump();

    final scrollable = tester.getRect(find.byType(Scrollable));
    expect(
      tester.getCenter(find.byKey(const ValueKey('scrollbarHintPill'))).dy,
      lessThan(scrollable.center.dy),
    );

    await gesture.up();
    await tester.pump(const Duration(milliseconds: 600));
  });

  testWidgets('the hint stays hidden when hintBuilder returns empty', (
    tester,
  ) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      TestApp(
        child: SizedBox(
          width: 300,
          height: 400,
          child: FloatingScrollbar(
            controller: controller,
            hintBuilder: (_) => '',
            child: ListView.builder(
              controller: controller,
              itemCount: 100,
              itemBuilder: (_, index) =>
                  SizedBox(height: 40, child: Text('$index')),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(Scrollable)),
    );
    await gesture.moveBy(const Offset(0, -400));
    await tester.pump();

    expect(find.byKey(const ValueKey('scrollbarHintPill')), findsNothing);

    await gesture.up();
    await tester.pump(const Duration(milliseconds: 600));
  });

  testWidgets(
    'the hint renders emoji with EmojiText and constrains overly long labels',
    (tester) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      const longEmojiLabel =
          '🇭🇰 VeryLongProxyGroupNameForTestingOverflowBehaviorInFloatingScrollbar';
      await tester.pumpWidget(
        TestApp(
          child: Center(
            child: SizedBox(
              width: 240,
              height: 400,
              child: FloatingScrollbar(
                controller: controller,
                hintBuilder: (_) => longEmojiLabel,
                child: ListView.builder(
                  controller: controller,
                  itemCount: 100,
                  itemBuilder: (_, index) =>
                      SizedBox(height: 40, child: Text('$index')),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final gesture = await tester.startGesture(
        tester.getCenter(find.byType(Scrollable)),
      );
      await gesture.moveBy(const Offset(0, -400));
      await tester.pump();

      final pill = find.byKey(const ValueKey('scrollbarHintPill'));
      expect(pill, findsOneWidget);
      expect(
        find.descendant(of: pill, matching: find.byType(EmojiText)),
        findsOneWidget,
      );
      expect(tester.getSize(pill).width, lessThanOrEqualTo(216));
      expect(tester.takeException(), isNull);

      await gesture.up();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();
    },
  );

  double hintOpacity(WidgetTester tester) => tester
      .widget<FadeTransition>(find.byKey(const ValueKey('scrollbarHintFade')))
      .opacity
      .value;

  Widget buildFloatingList(
    ScrollController controller, {
    String Function(double)? hintBuilder,
    DateTime Function()? now,
    bool disableAnimations = false,
  }) {
    Widget child = SizedBox(
      width: 300,
      height: 400,
      child: FloatingScrollbar(
        controller: controller,
        now: now,
        hintBuilder: hintBuilder ?? (_) => 'item',
        child: ListView.builder(
          controller: controller,
          itemCount: 100,
          itemBuilder: (_, index) =>
              SizedBox(height: 40, child: Text('$index')),
        ),
      ),
    );
    if (disableAnimations) {
      child = MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: child,
      );
    }
    return TestApp(child: Center(child: child));
  }

  testWidgets('the hint fades in on threshold, then fades out and unmounts', (
    tester,
  ) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      buildFloatingList(controller, now: tester.binding.clock.now),
    );
    await tester.pumpAndSettle();

    final pill = find.byKey(const ValueKey('scrollbarHintPill'));
    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(Scrollable)),
    );
    await gesture.moveBy(const Offset(0, -400));
    await tester.pump();
    expect(pill, findsOneWidget);
    expect(hintOpacity(tester), 0.0);

    await tester.pump(const Duration(milliseconds: 50));
    expect(hintOpacity(tester), inExclusiveRange(0.0, 1.0));

    await tester.pump(const Duration(milliseconds: 60));
    expect(hintOpacity(tester), 1.0);

    await gesture.up();
    await tester.pump();

    await tester.pump(const Duration(milliseconds: 500));
    expect(pill, findsOneWidget);
    expect(hintOpacity(tester), 1.0);

    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 150));
    expect(pill, findsOneWidget);
    expect(find.text('item'), findsOneWidget);
    expect(hintOpacity(tester), inExclusiveRange(0.0, 1.0));

    await tester.pumpAndSettle();
    expect(pill, findsNothing);
  });

  testWidgets('a small drag mid-fade restores the hint immediately', (
    tester,
  ) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      buildFloatingList(controller, now: tester.binding.clock.now),
    );
    await tester.pumpAndSettle();

    final pill = find.byKey(const ValueKey('scrollbarHintPill'));
    final firstGesture = await tester.startGesture(
      tester.getCenter(find.byType(Scrollable)),
    );
    await firstGesture.moveBy(const Offset(0, -400));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 120));
    await firstGesture.up();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 150));
    expect(pill, findsOneWidget);
    expect(hintOpacity(tester), inExclusiveRange(0.0, 1.0));

    final secondGesture = await tester.startGesture(
      tester.getCenter(find.byType(Scrollable)),
    );
    await secondGesture.moveBy(const Offset(0, -20));
    await tester.pump();
    expect(pill, findsOneWidget);
    expect(hintOpacity(tester), 1.0);

    await secondGesture.up();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
    expect(pill, findsNothing);
  });

  testWidgets('the hint skips fades when disableAnimations is true', (
    tester,
  ) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      buildFloatingList(
        controller,
        now: tester.binding.clock.now,
        disableAnimations: true,
      ),
    );
    await tester.pumpAndSettle();

    final pill = find.byKey(const ValueKey('scrollbarHintPill'));
    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(Scrollable)),
    );
    await gesture.moveBy(const Offset(0, -400));
    await tester.pump();
    expect(pill, findsOneWidget);
    expect(hintOpacity(tester), 1.0);

    await gesture.up();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(pill, findsOneWidget);
    await tester.pump(const Duration(milliseconds: 100));
    expect(pill, findsNothing);
  });

  testWidgets('below-threshold drag does not show the hint', (tester) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      buildFloatingList(controller, now: tester.binding.clock.now),
    );
    await tester.pumpAndSettle();

    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(Scrollable)),
    );
    await gesture.moveBy(const Offset(0, -100));
    await tester.pump();
    expect(find.byKey(const ValueKey('scrollbarHintPill')), findsNothing);

    await gesture.up();
    await tester.pumpAndSettle();
  });

  testWidgets('slow drags outside the 300ms window do not accumulate', (
    tester,
  ) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      buildFloatingList(controller, now: tester.binding.clock.now),
    );
    await tester.pumpAndSettle();

    final center = tester.getCenter(find.byType(Scrollable));
    final first = await tester.startGesture(center);
    await first.moveBy(const Offset(0, -200));
    await tester.pump();
    await first.up();

    await tester.pump(const Duration(milliseconds: 350));

    final second = await tester.startGesture(center);
    await second.moveBy(const Offset(0, -200));
    await tester.pump();
    expect(find.byKey(const ValueKey('scrollbarHintPill')), findsNothing);

    await second.up();
    await tester.pumpAndSettle();
  });

  testWidgets('back-and-forth jitter within 300ms does not show the hint', (
    tester,
  ) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      buildFloatingList(controller, now: tester.binding.clock.now),
    );
    await tester.pumpAndSettle();

    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(Scrollable)),
    );
    await gesture.moveBy(const Offset(0, -200));
    await tester.pump(const Duration(milliseconds: 50));
    await gesture.moveBy(const Offset(0, 200));
    await tester.pump(const Duration(milliseconds: 50));
    await gesture.moveBy(const Offset(0, -200));
    await tester.pump();
    expect(find.byKey(const ValueKey('scrollbarHintPill')), findsNothing);

    await gesture.up();
    await tester.pumpAndSettle();
  });

  testWidgets('mouse wheel scrolling past the threshold shows the hint', (
    tester,
  ) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      buildFloatingList(controller, now: tester.binding.clock.now),
    );
    await tester.pumpAndSettle();

    final pill = find.byKey(const ValueKey('scrollbarHintPill'));
    final center = tester.getCenter(find.byType(Scrollable));
    final pointer = TestPointer(1, PointerDeviceKind.mouse);
    await tester.sendEventToBinding(pointer.hover(center));

    await tester.sendEventToBinding(pointer.scroll(const Offset(0, 120)));
    await tester.pump(const Duration(milliseconds: 50));
    expect(pill, findsNothing);

    await tester.sendEventToBinding(pointer.scroll(const Offset(0, 120)));
    await tester.pump(const Duration(milliseconds: 50));
    expect(pill, findsNothing);

    await tester.sendEventToBinding(pointer.scroll(const Offset(0, 120)));
    await tester.pump();
    expect(pill, findsOneWidget);
    expect(hintOpacity(tester), 0.0);

    await tester.pump(const Duration(milliseconds: 110));
    expect(hintOpacity(tester), 1.0);

    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
    expect(pill, findsNothing);
  });

  testWidgets(
    'dragging the scrollbar thumb shows the hint immediately',
    variant: _desktop,
    (tester) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        buildFloatingList(controller, now: tester.binding.clock.now),
      );
      await tester.pumpAndSettle();

      final rect = tester.getRect(find.byType(Scrollable));
      final thumbPoint = Offset(rect.right - 4, rect.top + 20);
      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(gesture.removePointer);
      await gesture.addPointer(location: thumbPoint);
      await gesture.moveTo(thumbPoint);
      await tester.pumpAndSettle();

      await gesture.down(thumbPoint);
      await gesture.moveBy(const Offset(0, 10));
      await tester.pump();
      expect(find.byKey(const ValueKey('scrollbarHintPill')), findsOneWidget);
      expect(hintOpacity(tester), 1.0);

      await gesture.up();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();
    },
  );

  testWidgets('animateTo interrupting a short fling does not show the hint', (
    tester,
  ) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      buildFloatingList(controller, now: tester.binding.clock.now),
    );
    await tester.pumpAndSettle();

    await tester.fling(find.byType(Scrollable), const Offset(0, -100), 600);
    await tester.pump(const Duration(milliseconds: 16));
    expect(find.byKey(const ValueKey('scrollbarHintPill')), findsNothing);

    final animation = controller.animateTo(
      1500,
      duration: const Duration(milliseconds: 200),
      curve: Curves.linear,
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byKey(const ValueKey('scrollbarHintPill')), findsNothing);

    await tester.pumpAndSettle();
    await animation;
    expect(find.byKey(const ValueKey('scrollbarHintPill')), findsNothing);
  });
}
