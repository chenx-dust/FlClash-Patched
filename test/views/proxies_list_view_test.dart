import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/proxies/list.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/test_app.dart';
import '../helpers/test_profiles.dart';

void main() {
  testWidgets(
    'dragging ProxiesListView shows and updates the current group hint pill',
    (tester) async {
      tester.view.physicalSize = const Size(800, 600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final proxiesA = List.generate(
        40,
        (index) => Proxy(name: 'Node A-$index', type: 'Direct'),
      );
      final proxiesB = List.generate(
        20,
        (index) => Proxy(name: 'Node B-$index', type: 'Direct'),
      );
      final groups = [
        Group(
          name: '🇭🇰 Hong Kong',
          type: GroupType.Selector,
          hidden: false,
          now: 'Node A-0',
          all: proxiesA,
        ),
        Group(
          name: '🇺🇸 United States',
          type: GroupType.Selector,
          hidden: false,
          now: 'Node B-0',
          all: proxiesB,
        ),
        const Group(
          name: '🇯🇵 Japan',
          type: GroupType.Selector,
          hidden: false,
          now: 'DIRECT',
          all: [Proxy(name: 'DIRECT', type: 'Direct')],
        ),
        const Group(
          name: '🇸🇬 Singapore',
          type: GroupType.Selector,
          hidden: false,
          now: 'DIRECT',
          all: [Proxy(name: 'DIRECT', type: 'Direct')],
        ),
      ];
      final profile = Profile.normal().copyWith(
        currentGroupName: groups.first.name,
        selectedMap: {
          groups[0].name: 'Node A-0',
          groups[1].name: 'Node B-0',
          groups[2].name: 'DIRECT',
          groups[3].name: 'DIRECT',
        },
        unfoldSet: {groups[0].name, groups[1].name},
      );

      final container = ProviderContainer(
        overrides: [
          profilesProvider.overrideWith(() => TestProfiles([profile])),
          currentProfileIdProvider.overrideWithBuild((_, _) => profile.id),
          currentGroupsStateProvider.overrideWithValue(
            GroupsState(value: groups),
          ),
          groupsProvider.overrideWithValue(groups),
        ],
      );
      addTearDown(container.dispose);
      globalState.container = container;
      container
          .read(viewSizeProvider.notifier)
          .update((_) => const Size(800, 600));

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const TestApp(child: Scaffold(body: ProxiesListView())),
        ),
      );
      await tester.pump();

      const hintKey = ValueKey('scrollbarHintPill');
      expect(find.byKey(hintKey), findsNothing);

      final scrollable = find.byType(Scrollable).first;
      final gesture = await tester.startGesture(tester.getCenter(scrollable));
      await gesture.moveBy(const Offset(0, -100));
      await tester.pump();

      expect(find.byKey(hintKey), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(hintKey),
          matching: find.byType(EmojiText),
        ),
        findsOneWidget,
      );
      expect(
        tester
            .widget<EmojiText>(
              find.descendant(
                of: find.byKey(hintKey),
                matching: find.byType(EmojiText),
              ),
            )
            .text,
        groups.first.name,
      );

      final scrollState = tester.state<ScrollableState>(scrollable);
      scrollState.position.jumpTo(scrollState.position.maxScrollExtent);
      await gesture.moveBy(const Offset(0, -10));
      await tester.pump();

      expect(
        tester
            .widget<EmojiText>(
              find.descendant(
                of: find.byKey(hintKey),
                matching: find.byType(EmojiText),
              ),
            )
            .text,
        groups.last.name,
      );

      await gesture.up();
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byKey(hintKey), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byKey(hintKey), findsNothing);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );
}
