import 'dart:async';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/features/overwrite/rule.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/config/network.dart';
import 'package:fl_clash/views/connection/requests.dart';
import 'package:fl_clash/views/dashboard/widgets/start_button.dart';
import 'package:fl_clash/views/developer.dart';
import 'package:fl_clash/views/dns_queries.dart';
import 'package:fl_clash/views/logs.dart';
import 'package:fl_clash/views/proxies/setting.dart';
import 'package:fl_clash/views/theme.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/test_app.dart';

void main() {
  testWidgets(
    'DecorationListItem and CommonSelectedListItem follow M3 Expressive Segmented List specs',
    (tester) async {
      await tester.pumpWidget(
        TestApp(
          child: Scaffold(
            body: Builder(
              builder: (_) => ListView(
                children: [
                  generateSectionV3(
                    isFirst: true,
                    items: const [
                      DecorationListItem(title: Text('First')),
                      DecorationListItem(
                        title: Text('SelectedMiddle'),
                        isSelected: true,
                      ),
                      DecorationListItem(title: Text('Last')),
                    ],
                  ),
                  generateSectionV3(
                    items: const [DecorationListItem(title: Text('Single'))],
                  ),
                  CommonSelectedListItem(
                    isSelected: false,
                    title: const Text('Selectable'),
                    onSelected: () {},
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      CommonCard cardOf(String label) => tester.widget<CommonCard>(
        find.ancestor(of: find.text(label), matching: find.byType(CommonCard)),
      );

      expect(
        cardOf('First').shape,
        AppShape.of(
          AppRadius.vertical(top: AppCorner.md, bottom: AppCorner.xs),
        ),
      );
      expect(
        cardOf('SelectedMiddle').shape,
        AppShape.of(
          AppRadius.vertical(top: AppCorner.md, bottom: AppCorner.md),
        ),
      );
      expect(
        cardOf('Last').shape,
        AppShape.of(
          AppRadius.vertical(top: AppCorner.xs, bottom: AppCorner.md),
        ),
      );
      expect(
        cardOf('Single').shape,
        AppShape.of(
          AppRadius.vertical(top: AppCorner.md, bottom: AppCorner.md),
        ),
      );

      final firstRect = tester.getRect(
        find.ancestor(
          of: find.text('First'),
          matching: find.byType(CommonCard),
        ),
      );
      final middleRect = tester.getRect(
        find.ancestor(
          of: find.text('SelectedMiddle'),
          matching: find.byType(CommonCard),
        ),
      );
      expect(middleRect.top - firstRect.bottom, 2);
      expect(find.byType(Divider), findsNothing);

      final firstTile = tester.widget<ListTile>(
        find.ancestor(of: find.text('First'), matching: find.byType(ListTile)),
      );
      expect(firstTile.minTileHeight, greaterThanOrEqualTo(56));

      expect(cardOf('Selectable').radius, AppCorner.md);
      final selectableTile = tester.widget<ListTile>(
        find.ancestor(
          of: find.text('Selectable'),
          matching: find.byType(ListTile),
        ),
      );
      expect(selectableTile.minTileHeight, greaterThanOrEqualTo(56));
    },
  );

  testWidgets('InputDialog keeps Cancel alongside Reset and Submit', (
    tester,
  ) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container
        .read(viewSizeProvider.notifier)
        .update((_) => const Size(1400, 1000));

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const TestApp(
          child: Scaffold(
            body: InputDialog(title: 'Port', value: '7890', resetValue: '7891'),
          ),
        ),
      ),
    );

    expect(find.widgetWithText(TextButton, 'Reset'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Cancel'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Submit'), findsOneWidget);
  });

  testWidgets('AddDialog includes Cancel and Confirm actions', (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container
        .read(viewSizeProvider.notifier)
        .update((_) => const Size(1400, 1000));

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const TestApp(
          child: Scaffold(
            body: AddDialog(
              title: 'Add Header',
              valueField: Field(label: 'Value', value: ''),
            ),
          ),
        ),
      ),
    );

    expect(find.widgetWithText(TextButton, 'Cancel'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Confirm'), findsOneWidget);
  });

  testWidgets(
    'CommonScaffold search bar uses ColorScheme surfaceContainerHigh',
    (tester) async {
      await tester.pumpWidget(
        TestApp(
          wrapInProviderScope: true,
          child: CommonScaffold(
            title: 'Search Host',
            searchState: AppBarSearchState(onSearch: (_) {}, query: 'initial'),
            body: const SizedBox.shrink(),
          ),
        ),
      );

      final appBarFinder = find.byType(AppBar);
      expect(appBarFinder, findsOneWidget);
      final appBarTheme = Theme.of(tester.element(appBarFinder)).appBarTheme;
      final colorScheme = Theme.of(tester.element(appBarFinder)).colorScheme;
      expect(appBarTheme.backgroundColor, colorScheme.surfaceContainerHigh);
    },
  );

  testWidgets('DeveloperView groups actions with DecorationListItem', (
    tester,
  ) async {
    globalState.appEnv = 'dev';
    final container = ProviderContainer();
    addTearDown(container.dispose);
    globalState.container = container;

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const TestApp(child: DeveloperView()),
      ),
    );

    expect(find.byType(DecorationListItem), findsWidgets);
  });

  testWidgets(
    'networkOptionsItems gives the last visible row bottom xl corners when RouteAddressItem is omitted',
    (tester) async {
      await tester.pumpWidget(
        TestApp(
          wrapInProviderScope: true,
          child: Scaffold(
            body: Builder(
              builder: (_) => SingleChildScrollView(
                child: Column(
                  children: [
                    generateSectionV3(
                      isFirst: true,
                      items: networkOptionsItems(
                        isDesktop: false,
                        isMacOS: false,
                        isIOS: false,
                        showCongestionController: false,
                        showForwardMulticast: false,
                        showRouteAddress: false,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );

      final lastCard = tester.widget<CommonCard>(
        find.descendant(
          of: find.byType(RouteModeItem),
          matching: find.byType(CommonCard),
        ),
      );
      expect(
        lastCard.shape,
        AppShape.of(
          AppRadius.vertical(top: AppCorner.xs, bottom: AppCorner.md),
        ),
      );
    },
  );

  testWidgets(
    'ConnectedButtonGroup uses M3 Expressive Small specs, pressed morph, and Tonal colors',
    (tester) async {
      var selected = 'first';

      await tester.pumpWidget(
        TestApp(
          child: Scaffold(
            body: StatefulBuilder(
              builder: (_, setState) => ConnectedButtonGroup<String>(
                items: const [
                  ConnectedButtonGroupItem(
                    value: 'first',
                    label: 'First',
                    icon: Symbols.auto_mode,
                  ),
                  ConnectedButtonGroupItem(
                    value: 'second',
                    label: 'Second',
                    icon: Symbols.light_mode,
                  ),
                  ConnectedButtonGroupItem(
                    value: 'third',
                    label: 'Third',
                    icon: Symbols.dark_mode,
                  ),
                ],
                selected: selected,
                onSelected: (value) => setState(() => selected = value),
              ),
            ),
          ),
        ),
      );

      final groupFinder = find.byType(ConnectedButtonGroup<String>);
      final groupRow = tester.widget<Row>(
        find.descendant(of: groupFinder, matching: find.byType(Row)).first,
      );
      expect(groupRow.spacing, 2);

      final firstIcon = tester.widget<Icon>(
        find.descendant(of: groupFinder, matching: find.byType(Icon)).first,
      );
      expect(firstIcon.size, 20);

      FilledButton buttonOf(String label) => tester.widget<FilledButton>(
        find.ancestor(
          of: find.text(label),
          matching: find.byType(FilledButton),
        ),
      );

      RoundedSuperellipseBorder buttonShape(
        String label, {
        Set<WidgetState> states = const {},
      }) =>
          buttonOf(label).style!.shape!.resolve(states)!
              as RoundedSuperellipseBorder;

      final colorScheme = Theme.of(tester.element(groupFinder)).colorScheme;
      expect(
        buttonOf('First').style!.padding!.resolve({}),
        const EdgeInsets.symmetric(horizontal: 16),
      );
      expect(
        buttonOf('First').style!.backgroundColor!.resolve({}),
        colorScheme.secondary,
      );
      expect(
        buttonOf('Second').style!.backgroundColor!.resolve({}),
        colorScheme.secondaryContainer,
      );

      const outer = Radius.circular(AppCorner.lg);
      const inner = Radius.circular(AppCorner.sm);
      const pressedOuter = Radius.circular(AppCorner.sm);
      const pressedInner = Radius.circular(AppCorner.xs);

      expect(
        buttonShape('First').borderRadius,
        const BorderRadiusDirectional.all(outer),
      );
      expect(
        buttonShape('Second').borderRadius,
        const BorderRadiusDirectional.horizontal(start: inner, end: inner),
      );
      expect(
        buttonShape('Third').borderRadius,
        const BorderRadiusDirectional.horizontal(start: inner, end: outer),
      );

      expect(
        buttonShape('First', states: {WidgetState.pressed}).borderRadius,
        const BorderRadiusDirectional.all(pressedOuter),
      );
      expect(
        buttonShape('Second', states: {WidgetState.pressed}).borderRadius,
        const BorderRadiusDirectional.horizontal(
          start: pressedInner,
          end: pressedInner,
        ),
      );
      expect(
        buttonShape('Third', states: {WidgetState.pressed}).borderRadius,
        const BorderRadiusDirectional.horizontal(
          start: pressedInner,
          end: pressedOuter,
        ),
      );

      await tester.tap(find.text('Second'));
      await tester.pumpAndSettle();

      expect(selected, 'second');
      expect(
        buttonShape('First').borderRadius,
        const BorderRadiusDirectional.horizontal(start: outer, end: inner),
      );
      expect(
        buttonShape('Second').borderRadius,
        const BorderRadiusDirectional.all(outer),
      );
    },
  );

  testWidgets('ThemeView renders M3 ConnectedButtonGroup for ThemeMode', (
    tester,
  ) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    globalState.container = container;

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const TestApp(child: ThemeView()),
      ),
    );

    expect(find.byType(ConnectedButtonGroup<ThemeMode>), findsOneWidget);
  });

  testWidgets(
    'ProxiesSetting uses ConnectedButtonGroup, ChoiceChips, and ExcludeSemantics when collapsed',
    (tester) async {
      final container = ProviderContainer(
        overrides: [
          proxiesStyleSettingProvider.overrideWithBuild(
            (_, _) => const ProxiesStyleProps(type: ProxiesType.tab),
          ),
        ],
      );
      addTearDown(container.dispose);
      globalState.container = container;

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const TestApp(
            child: SheetProvider(
              type: SheetType.bottomSheet,
              child: AdaptiveSheetScaffold(
                title: 'Settings',
                body: ProxiesSetting(),
              ),
            ),
          ),
        ),
      );

      expect(find.byType(ConnectedButtonGroup<ProxiesType>), findsOneWidget);
      expect(find.byType(ChoiceChip), findsWidgets);

      final iconStyleTitle = tester
          .element(find.byType(ProxiesSetting))
          .appLocalizations
          .iconStyle;
      final excluded = find.ancestor(
        of: find.text(iconStyleTitle),
        matching: find.byWidgetPredicate(
          (widget) => widget is ExcludeSemantics && widget.excluding,
        ),
      );
      expect(excluded, findsWidgets);
    },
  );

  testWidgets(
    'LogsView, DnsQueriesView, and RequestsView expose FAB tooltips',
    (tester) async {
      Future<void> verifyView(Widget view) async {
        final container = ProviderContainer();
        addTearDown(container.dispose);
        globalState.container = container;

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: TestApp(child: view),
          ),
        );

        final fabFinder = find.byType(FloatingActionButton);
        expect(fabFinder, findsOneWidget);
        final fab = tester.widget<FloatingActionButton>(fabFinder);
        expect(fab.tooltip, isNotNull);
        expect(fab.tooltip, isNotEmpty);

        await tester.pumpWidget(const SizedBox.shrink());
      }

      await verifyView(const LogsView());
      await verifyView(const DnsQueriesView());
      await verifyView(const RequestsView());
    },
  );

  testWidgets(
    'StartButton exposes Start/Stop tooltip and excludes stopped runtime semantics',
    (tester) async {
      final container = ProviderContainer(
        overrides: [
          profilesProvider.overrideWithValue([
            const Profile(id: 1, autoUpdateDuration: Duration.zero),
          ]),
          suspendProvider.overrideWithValue(false),
        ],
      );
      addTearDown(container.dispose);
      globalState.container = container;

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: TestApp(
            includeNavigatorKey: false,
            setTheme: false,
            homeBuilder: (child) => Scaffold(floatingActionButton: child),
            child: const StartButton(),
          ),
        ),
      );
      await tester.pump();

      final l10n = tester.element(find.byType(StartButton)).appLocalizations;
      var fab = tester.widget<FloatingActionButton>(
        find.byType(FloatingActionButton),
      );
      expect(fab.tooltip, l10n.start);
      final stoppedExclude = tester.widget<ExcludeSemantics>(
        find.ancestor(
          of: find.byType(RunTimeText),
          matching: find.byType(ExcludeSemantics),
        ),
      );
      expect(stoppedExclude.excluding, isTrue);

      container.read(runTimeProvider.notifier).value = 1000;
      await tester.pump();

      fab = tester.widget<FloatingActionButton>(
        find.byType(FloatingActionButton),
      );
      expect(fab.tooltip, l10n.stop);
      final runningExclude = tester.widget<ExcludeSemantics>(
        find.ancestor(
          of: find.byType(RunTimeText),
          matching: find.byType(ExcludeSemantics),
        ),
      );
      expect(runningExclude.excluding, isFalse);
    },
  );

  testWidgets('CommonFloatingActionButton retains tooltip when collapsed', (
    tester,
  ) async {
    await tester.pumpWidget(
      TestApp(
        child: Scaffold(
          floatingActionButton: CommonScaffoldFabExtendedProvider(
            isExtended: false,
            child: CommonFloatingActionButton(
              onPressed: () {},
              icon: const Icon(Symbols.add),
              label: 'Add Item',
            ),
          ),
        ),
      ),
    );

    final fab = tester.widget<FloatingActionButton>(
      find.byType(FloatingActionButton),
    );
    expect(fab.tooltip, 'Add Item');
  });

  testWidgets(
    'AddOrEditRuleDialog includes Cancel and uses FilterChip for flags',
    (tester) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      container
          .read(viewSizeProvider.notifier)
          .update((_) => const Size(1400, 1000));

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const TestApp(
            child: Scaffold(
              body: AddOrEditRuleDialog(
                rule: Rule(
                  id: 1,
                  ruleAction: RuleAction.IP_CIDR,
                  content: '1.1.1.0/24',
                  ruleTarget: 'DIRECT',
                ),
              ),
            ),
          ),
        ),
      );

      expect(find.widgetWithText(TextButton, 'Cancel'), findsOneWidget);
      expect(find.widgetWithText(TextButton, 'Confirm'), findsOneWidget);
      expect(find.byType(FilterChip), findsNWidgets(2));
      expect(ruleItemHeight, greaterThanOrEqualTo(58));
    },
  );

  testWidgets(
    'Dialogs.showMessage tints destructive confirm action with error',
    (tester) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      container
          .read(viewSizeProvider.notifier)
          .update((_) => const Size(1400, 1000));
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const TestApp(child: Scaffold(body: SizedBox.shrink())),
        ),
      );
      final context = tester.element(find.byType(Scaffold));
      unawaited(
        dialogs.showMessage(
          context: context,
          confirmText: 'Delete',
          destructive: true,
          message: const TextSpan(text: 'Delete item?'),
        ),
      );
      await tester.pumpAndSettle();

      final deleteButton = tester.widget<TextButton>(
        find.widgetWithText(TextButton, 'Delete'),
      );
      final colorScheme = Theme.of(context).colorScheme;
      expect(
        deleteButton.style?.foregroundColor?.resolve({}),
        colorScheme.error,
      );

      await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'UpdateProgressDialog clamps progress to 1.0 and disables Cancel while cancelling',
    (tester) async {
      final completer = Completer<void>();
      late void Function(int, int) emitProgress;

      final container = ProviderContainer();
      addTearDown(container.dispose);
      container
          .read(viewSizeProvider.notifier)
          .update((_) => const Size(1400, 1000));
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const TestApp(child: Scaffold(body: SizedBox.shrink())),
        ),
      );
      final context = tester.element(find.byType(Scaffold));
      unawaited(
        dialogs.showCommonDialog<void>(
          context: context,
          child: UpdateProgressDialog<void>(
            expectedTotal: 100,
            task: (onProgress, _) {
              emitProgress = onProgress;
              return completer.future;
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      emitProgress(150, 100);
      await tester.pump();

      final indicator = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      expect(indicator.value, 1.0);
      expect(indicator.semanticsValue, '100%');

      await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
      await tester.pump();

      final cancelButton = tester.widget<TextButton>(
        find.widgetWithText(TextButton, 'Cancel'),
      );
      expect(cancelButton.onPressed, isNull);

      completer.complete();
      await tester.pumpAndSettle();
    },
  );
}
