import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/manager/app_manager.dart';
import 'package:fl_clash/models/common.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';

typedef OnSelected = void Function(int index);

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  late final HomeNavigatorObserver _navigatorObserver = HomeNavigatorObserver(
    onSubroutesChanged: _handleSubroutesChanged,
  );
  PageLabel? _routeOwner;
  bool _isSwitchingPage = false;

  void _handleSubroutesChanged(bool hasSubroutes) {
    final pageLabel = ref.read(currentPageLabelProvider);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final owner = hasSubroutes ? _routeOwner ?? pageLabel : null;
      if (owner == _routeOwner) return;
      setState(() => _routeOwner = owner);
    });
  }

  Future<void> _handleToPage(PageLabel pageLabel) async {
    final currentPageLabel = ref.read(currentPageLabelProvider);
    if (_isSwitchingPage || pageLabel == currentPageLabel) {
      return;
    }
    _isSwitchingPage = true;
    try {
      if (!await _navigatorObserver.popToRoot()) {
        return;
      }
      ref.read(currentPageLabelProvider.notifier).toPage(pageLabel);
    } finally {
      _isSwitchingPage = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasViewSize = ref.watch(
      viewSizeProvider.select((size) => !size.isEmpty),
    );
    if (!hasViewSize) {
      return const SizedBox.shrink();
    }
    final pageLabel = ref.watch(currentPageLabelProvider);
    return HomeBackScopeContainer(
      onMaybePop: _navigatorObserver.maybePop,
      child: AppSidebarContainer(
        onDestinationSelected: _handleToPage,
        child: FocusTraversalGroup(
          policy: PageTraversalPolicy(),
          child: PageActivityScope(
            isActive: _routeOwner == null || _routeOwner == pageLabel,
            child: NotificationListener<CommonPopScopeAttemptNotification>(
              onNotification: _navigatorObserver.onPopScopeAttempt,
              child: RouteCurrentScope(
                isCurrent:
                    RouteCurrentScope.isCurrentOf(context) &&
                    (ModalRoute.isCurrentOf(context) ?? true),
                child: Navigator(
                  observers: [_navigatorObserver],
                  onGenerateRoute: (_) => CommonRoute<void>(
                    builder: (context) => _HomeShell(
                      onDestinationSelected: _handleToPage,
                      child: Consumer(
                        builder: (_, ref, _) {
                          final navigationItems = ref
                              .watch(currentNavigationItemsStateProvider)
                              .value;
                          return _HomePageView(
                            navigationItems: navigationItems,
                            pageBuilder: (_, index) {
                              final item = navigationItems[index];
                              return _NavigationPage(
                                key: ValueKey(item.label),
                                item: item,
                                view: item.builder(context),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                  routeDirectionalTraversalEdgeBehavior:
                      TraversalEdgeBehavior.parentScope,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeShell extends ConsumerWidget {
  const _HomeShell({required this.child, required this.onDestinationSelected});

  final Widget child;
  final ValueChanged<PageLabel> onDestinationSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(navigationStateProvider);
    final isMobile = state.viewMode == ViewMode.mobile;
    final navigationItems = state.navigationItems;
    return Material(
      color: context.colorScheme.surface,
      child: Column(
        children: [
          Flexible(
            flex: 1,
            child: FocusTraversalGroup(
              policy: PageTraversalPolicy(),
              child: MediaQuery.removePadding(
                removeTop: false,
                removeBottom: isMobile,
                removeLeft: isMobile,
                removeRight: isMobile,
                context: context,
                child: child,
              ),
            ),
          ),
          AnimatedVisibility.bottomNavigation(
            visible: isMobile,
            child: MediaQuery.removePadding(
              removeTop: true,
              removeBottom: false,
              removeLeft: true,
              removeRight: true,
              context: context,
              child: NavigationBarTheme(
                data: _NavigationBarDefaultsM3(context),
                child: NavigationBar(
                  destinations: [
                    for (final item in navigationItems)
                      NavigationDestination(
                        icon: NavDestinationAnchor(
                          label: item.label,
                          child: AnimatedIconTheme(child: item.icon),
                        ),
                        label: item.label.label,
                      ),
                  ],
                  onDestinationSelected: (index) {
                    onDestinationSelected(navigationItems[index].label);
                  },
                  selectedIndex: state.currentIndex,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavigationPage extends ConsumerWidget {
  const _NavigationPage({super.key, required this.item, required this.view});

  final NavigationItem item;
  final Widget view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isActive = ref.watch(
      currentPageLabelProvider.select((label) => label == item.label),
    );
    return PageActivityScope(
      isActive: isActive,
      child: ExcludeFocus(
        excluding: !isActive,
        child: KeepScope(
          keep: item.keep,
          child: PageFocusScope(child: view),
        ),
      ),
    );
  }
}

class HomeNavigatorObserver extends NavigatorObserver {
  HomeNavigatorObserver({this.onSubroutesChanged});

  final ValueChanged<bool>? onSubroutesChanged;
  NavigatorState? _trackedNavigator;
  final List<Route<dynamic>> _routes = [];
  List<Future<void>>? _pendingPopAttempts;

  void _notifySubroutesChanged() {
    onSubroutesChanged?.call(
      _routes
          .skip(1)
          .any((route) => route is ModalRoute && route is! PopupRoute),
    );
  }

  bool onPopScopeAttempt(CommonPopScopeAttemptNotification notification) {
    _pendingPopAttempts?.add(notification.completion);
    return false;
  }

  void _track(Route<dynamic> route) {
    if (_trackedNavigator == route.navigator) {
      return;
    }
    _trackedNavigator = route.navigator;
    _routes.clear();
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _track(route);
    _routes.add(route);
    _notifySubroutesChanged();
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _routes.remove(route);
    _notifySubroutesChanged();
    super.didPop(route, previousRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _routes.remove(route);
    _notifySubroutesChanged();
    super.didRemove(route, previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    if (oldRoute != null) {
      final index = _routes.indexOf(oldRoute);
      if (index != -1) {
        if (newRoute == null) {
          _routes.removeAt(index);
        } else {
          _track(newRoute);
          _routes[index] = newRoute;
        }
      }
    }
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    _notifySubroutesChanged();
  }

  Future<bool> popToRoot() async {
    final currentNavigator = navigator;
    if (currentNavigator == null) {
      return true;
    }
    while (_routes.length > 1 && currentNavigator.canPop()) {
      final route = _routes.last;
      final popAttempts = <Future<void>>[];
      _pendingPopAttempts = popAttempts;
      try {
        await currentNavigator.maybePop();
      } finally {
        _pendingPopAttempts = null;
      }
      if (_routes.contains(route)) {
        if (popAttempts.isEmpty) {
          return false;
        }
        await Future.wait(popAttempts);
        if (_routes.contains(route)) {
          return false;
        }
      }
    }
    return _routes.length <= 1;
  }

  Future<bool> maybePop() async => await navigator?.maybePop() ?? false;
}

class _HomePageView extends ConsumerStatefulWidget {
  final IndexedWidgetBuilder pageBuilder;
  final List<NavigationItem> navigationItems;

  const _HomePageView({
    required this.pageBuilder,
    required this.navigationItems,
  });

  @override
  ConsumerState createState() => _HomePageViewState();
}

class _HomePageViewState extends ConsumerState<_HomePageView> {
  late PageController _pageController;
  int _programmaticPageChangeCount = 0;
  bool _isUpdatingPageLabelFromView = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _pageIndex);
    ref.listenManual(currentPageLabelProvider, (prev, next) {
      if (prev != next) {
        _closePopupMenus(prev);
        if (!_isUpdatingPageLabelFromView) {
          _toPage(next);
        }
      }
    });
  }

  @override
  void didUpdateWidget(covariant _HomePageView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.navigationItems.length != widget.navigationItems.length) {
      _updatePageController();
    }
  }

  int get _pageIndex {
    final pageLabel = ref.read(currentPageLabelProvider);
    return widget.navigationItems.indexWhere((item) => item.label == pageLabel);
  }

  Future<void> _toPage(
    PageLabel pageLabel, [
    bool ignoreAnimateTo = false,
  ]) async {
    if (!mounted) {
      return;
    }
    final index = widget.navigationItems.indexWhere(
      (item) => item.label == pageLabel,
    );
    if (index == -1) {
      return;
    }
    final isAnimateToPage = ref.read(appSettingProvider).isAnimateToPage;
    _programmaticPageChangeCount++;
    try {
      final duration = context.motionDuration(midDuration);
      if (isAnimateToPage && !ignoreAnimateTo && duration > Duration.zero) {
        await _pageController.animateToPage(
          index,
          duration: duration,
          curve: Curves.easeOutCubic,
        );
      } else {
        _pageController.jumpToPage(index);
      }
    } finally {
      _programmaticPageChangeCount--;
    }
  }

  void _handlePageChanged(int index) {
    if (_programmaticPageChangeCount > 0 ||
        index < 0 ||
        index >= widget.navigationItems.length) {
      return;
    }
    final pageLabel = widget.navigationItems[index].label;
    if (pageLabel == ref.read(currentPageLabelProvider)) {
      return;
    }
    _isUpdatingPageLabelFromView = true;
    try {
      ref.read(currentPageLabelProvider.notifier).toPage(pageLabel);
    } finally {
      _isUpdatingPageLabelFromView = false;
    }
  }

  void _updatePageController() {
    final pageLabel = ref.read(currentPageLabelProvider);
    _toPage(pageLabel, true);
  }

  void _closePopupMenus(PageLabel? pageLabel) {
    if (pageLabel == null) {
      return;
    }
    final pageContext = GlobalObjectKey(pageLabel).currentContext;
    if (pageContext != null) {
      CommonPopupRoute.closeAll(pageContext);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final itemCount = ref.watch(
      currentNavigationItemsStateProvider.select((state) => state.value.length),
    );
    final isMobile = ref.read(isMobileViewProvider);
    final isSwipeToPage = ref.watch(
      appSettingProvider.select((state) => state.isSwipeToPage),
    );
    return PageView.builder(
      scrollDirection: isMobile ? Axis.horizontal : Axis.vertical,
      controller: _pageController,
      physics: isMobile && isSwipeToPage
          ? null
          : const NeverScrollableScrollPhysics(),
      onPageChanged: isMobile && isSwipeToPage ? _handlePageChanged : null,
      itemCount: itemCount,
      findChildIndexCallback: (key) {
        if (key is! ValueKey<PageLabel>) {
          return null;
        }
        final index = widget.navigationItems.indexWhere(
          (item) => item.label == key.value,
        );
        return index == -1 ? null : index;
      },
      itemBuilder: (context, index) {
        return widget.pageBuilder(context, index);
      },
    );
  }
}

class _NavigationBarDefaultsM3 extends NavigationBarThemeData {
  _NavigationBarDefaultsM3(this.context)
    : super(
        height: 80.0,
        elevation: 3.0,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      );

  final BuildContext context;
  late final ColorScheme _colors = Theme.of(context).colorScheme;
  late final TextTheme _textTheme = Theme.of(context).textTheme;

  @override
  Color? get backgroundColor => _colors.surfaceContainer;

  @override
  Color? get shadowColor => Colors.transparent;

  @override
  Color? get surfaceTintColor => Colors.transparent;

  @override
  WidgetStateProperty<IconThemeData?>? get iconTheme {
    return WidgetStateProperty.resolveWith((Set<WidgetState> states) {
      return IconThemeData(
        size: 24.0,
        fill: states.contains(WidgetState.selected) ? 1.0 : 0.0,
        opticalSize: 24.0,
        color: states.contains(WidgetState.disabled)
            ? _colors.onSurfaceVariant.opacity38
            : states.contains(WidgetState.selected)
            ? _colors.onSecondaryContainer
            : _colors.onSurfaceVariant,
      );
    });
  }

  @override
  Color? get indicatorColor => _colors.secondaryContainer;

  @override
  ShapeBorder? get indicatorShape => AppShape.full;

  @override
  WidgetStateProperty<TextStyle?>? get labelTextStyle {
    return WidgetStateProperty.resolveWith((Set<WidgetState> states) {
      final isSelected = states.contains(WidgetState.selected);
      final TextStyle style = _textTheme.labelMedium!;
      return style.copyWith(
        overflow: TextOverflow.ellipsis,
        fontWeight: isSelected ? FontWeight.w600 : style.fontWeight,
        color: states.contains(WidgetState.disabled)
            ? _colors.onSurfaceVariant.opacity38
            : isSelected
            ? _colors.onSurface
            : _colors.onSurfaceVariant,
      );
    });
  }
}

class HomeBackScopeContainer extends ConsumerStatefulWidget {
  final Widget child;
  final Future<bool> Function() onMaybePop;

  const HomeBackScopeContainer({
    super.key,
    required this.onMaybePop,
    required this.child,
  });

  @override
  ConsumerState<HomeBackScopeContainer> createState() =>
      _HomeBackScopeContainerState();
}

class _HomeBackScopeContainerState
    extends ConsumerState<HomeBackScopeContainer> {
  bool _canHandlePop = false;

  bool _focusTvBack(BuildContext context) {
    if (releaseEditableFocus()) {
      return true;
    }
    if (focusIsInNavigation()) {
      return false;
    }
    return focusNavigationDestination(
      context,
      ref.read(currentPageLabelProvider),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ref.watch(isMobileViewProvider);
    final isTV = ref.watch(tvLayoutProvider);
    final backToDashboard = ref.watch(
      appSettingProvider.select((state) => state.backToDashboard),
    );
    final pageLabel = ref.watch(currentPageLabelProvider);
    return CommonPopScope(
      canPop:
          !isTV &&
          !_canHandlePop &&
          !(backToDashboard && pageLabel != PageLabel.dashboard) &&
          (defaultTargetPlatform == TargetPlatform.android
              ? ref.watch(
                  appSettingProvider.select((state) => state.minimizeOnExit),
                )
              : isMobile),
      onPop: (context) async {
        if (await widget.onMaybePop()) {
          return false;
        }
        if (!context.mounted) {
          return false;
        }
        if (isTV && _focusTvBack(context)) {
          return false;
        }
        final backToDashboard = ref.read(appSettingProvider).backToDashboard;
        final pageLabel = ref.read(currentPageLabelProvider);
        if (backToDashboard && pageLabel != PageLabel.dashboard) {
          ref
              .read(currentPageLabelProvider.notifier)
              .toPage(PageLabel.dashboard);
          if (isTV) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!context.mounted) {
                return;
              }
              focusNavigationDestination(context, PageLabel.dashboard);
            });
          }
          return false;
        }
        await ref.read(systemActionProvider.notifier).handleClose();
        return false;
      },
      child: NotificationListener<NavigationNotification>(
        onNotification: (notification) {
          if (_canHandlePop != notification.canHandlePop) {
            setState(() {
              _canHandlePop = notification.canHandlePop;
            });
          }
          return false;
        },
        child: widget.child,
      ),
    );
  }
}
