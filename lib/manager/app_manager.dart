import 'dart:async';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/manager/window_manager.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/widgets/animated_visibility.dart';
import 'package:fl_clash/widgets/focus.dart';
import 'package:fl_clash/widgets/icon.dart';
import 'package:flutter/foundation.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:window_manager/window_manager.dart';

class AppStateManager extends ConsumerStatefulWidget {
  final Widget child;

  const AppStateManager({super.key, required this.child});

  @override
  ConsumerState<AppStateManager> createState() => _AppStateManagerState();
}

class _AppStateManagerState extends ConsumerState<AppStateManager>
    with WidgetsBindingObserver {
  int _lifecycleRevision = 0;

  void _handleBackgroundChanged() {
    if (!globalState.isBackground.value) {
      _lifecycleRevision++;
    }
  }

  bool _isInactiveCurrent(int revision, int foregroundRevision) {
    return mounted &&
        revision == _lifecycleRevision &&
        foregroundRevision == globalState.foregroundRevision &&
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.inactive;
  }

  void _syncForegroundTickerSettings(AppSettingProps appSetting) {
    foregroundTicker.updateSettings(
      interval: Duration(seconds: appSetting.foregroundTickerInterval),
      slowInterval: Duration(seconds: appSetting.foregroundTickerIdleInterval),
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    globalState.isBackground.addListener(_handleBackgroundChanged);
    _syncForegroundTickerSettings(ref.read(appSettingProvider));
    ref.listenManual(
      appSettingProvider.select(
        (state) => (
          state.foregroundTickerInterval,
          state.foregroundTickerIdleWhenUnfocused,
          state.foregroundTickerIdleInterval,
        ),
      ),
      (_, _) {
        final appSetting = ref.read(appSettingProvider);
        _syncForegroundTickerSettings(appSetting);
        if (!appSetting.foregroundTickerIdleWhenUnfocused &&
            !globalState.isBackground.value) {
          globalState.handleForeground();
        }
      },
    );
    ref.listenManual(checkIpProvider, (prev, next) {
      if (prev != next && next.isInit && next.containsDetection) {
        ref.read(networkDetectionProvider.notifier).startCheck();
      }
    });
    ref.listenManual(configProvider, (prev, next) {
      if (prev != next) {
        ref.read(storeActionProvider.notifier).savePreferencesDebounce();
      }
    });
    ref.listenManual(needUpdateGroupsProvider, (prev, next) {
      if (prev != next) {
        ref.read(proxiesActionProvider.notifier).updateGroupsDebounce();
      }
    });
    if (!system.isIOS) {
      ref.listenManual(suspendProvider, (prev, next) {
        final isStart = ref.read(isStartProvider);
        if (prev != next && isStart) {
          debouncer.call(FunctionTag.suspend, () async {
            final core = ref.read(coreHandlerProvider);
            if (next == true) {
              await core.stopListener();
            } else {
              await core.startListener();
            }
            ref.read(checkIpNumProvider.notifier).add();
          });
        }
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    globalState.isBackground.removeListener(_handleBackgroundChanged);
    debouncer.cancel(FunctionTag.background);
    throttler.cancel(FunctionTag.foreground);
    super.dispose();
  }

  @override
  Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
    final revision = ++_lifecycleRevision;
    commonPrint.log('$state', logLevel: LogLevel.debug);
    switch (state) {
      case AppLifecycleState.inactive:
        if (system.isDesktop) {
          final foregroundRevision = globalState.foregroundRevision;
          final isVisible = await windowManager.isVisible();
          if (!_isInactiveCurrent(revision, foregroundRevision)) {
            return;
          }
          final isMinimized = await windowManager.isMinimized();
          if (!_isInactiveCurrent(revision, foregroundRevision)) {
            return;
          }
          if (isVisible && !isMinimized) {
            if (ref
                .read(appSettingProvider)
                .foregroundTickerIdleWhenUnfocused) {
              foregroundTicker.slow();
            }
            break;
          }
        }
        globalState.handleBackground();
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        globalState.handleBackground();
        break;
      case AppLifecycleState.resumed:
        if (ref.read(excludeSSIDsProvider).isNotEmpty) {
          unawaited(ref.read(locationPermissionsProvider.notifier).refresh());
        }
        globalState.handleForeground();
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          ref.read(setupActionProvider.notifier).tryCheckIp();
        });
        break;
      default:
        break;
    }
  }

  @override
  void didChangePlatformBrightness() {
    ref.read(themeActionProvider.notifier).updateBrightness();
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerHover: (_) {
        if (!globalState.isBackground.value) {
          render?.resume();
        }
      },
      child: widget.child,
    );
  }
}

class AppEnvManager extends StatelessWidget {
  final Widget child;

  const AppEnvManager({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    if (kDebugMode) {
      return Banner(
        message: 'DEBUG',
        location: BannerLocation.topEnd,
        child: child,
      );
    }
    return child;
  }
}

class _SidebarRail extends StatelessWidget {
  const _SidebarRail({
    required this.items,
    required this.currentIndex,
    required this.showLabel,
    required this.onSelected,
  });

  final List<NavigationItem> items;
  final int currentIndex;
  final bool showLabel;
  final void Function(int index) onSelected;

  @override
  Widget build(BuildContext context) {
    final labelStyle = context.textTheme.labelMedium!;
    final selectedLabelStyle = labelStyle.copyWith(
      color: context.colorScheme.onSurface,
      fontWeight: FontWeight.w600,
    );
    final unselectedLabelStyle = labelStyle.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: NavigationRail(
            scrollable: true,
            backgroundColor: Colors.transparent,
            selectedLabelTextStyle: selectedLabelStyle,
            unselectedLabelTextStyle: unselectedLabelStyle,
            selectedIconTheme: IconThemeData(
              size: 24.0,
              fill: 1.0,
              opticalSize: 24.0,
              color: context.colorScheme.onSecondaryContainer,
            ),
            unselectedIconTheme: IconThemeData(
              size: 24.0,
              fill: 0.0,
              opticalSize: 24.0,
              color: context.colorScheme.onSurfaceVariant,
            ),
            destinations: [
              for (final item in items)
                NavigationRailDestination(
                  icon: NavDestinationAnchor(
                    label: item.label,
                    child: AnimatedIconTheme(child: item.icon),
                  ),
                  label: Text(
                    item.label.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onDestinationSelected: onSelected,
            extended: false,
            selectedIndex: currentIndex,
            labelType: showLabel
                ? NavigationRailLabelType.all
                : NavigationRailLabelType.none,
          ),
        ),
      ],
    );
  }
}

class AppSidebarContainer extends ConsumerWidget {
  final Widget child;
  final FutureOr<void> Function(PageLabel pageLabel)? onDestinationSelected;

  const AppSidebarContainer({
    super.key,
    required this.child,
    this.onDestinationSelected,
  });

  Widget _buildBackground({
    required BuildContext context,
    required Widget child,
  }) {
    return Material(color: context.colorScheme.surface, child: child);
  }

  void _updateSideBarWidth(WidgetRef ref, double contentWidth) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(sideWidthProvider.notifier).value =
          ref.read(viewSizeProvider.select((state) => state.width)) -
          contentWidth;
    });
  }

  Future<void> _handleToPage(WidgetRef ref, PageLabel pageLabel) async {
    final focusNode = FocusManager.instance.primaryFocus;
    final preserveNavigationFocus =
        focusNode?.context?.findAncestorWidgetOfExactType<NavigationRail>() !=
        null;
    final onDestinationSelected = this.onDestinationSelected;
    if (onDestinationSelected == null) {
      ref.read(currentPageLabelProvider.notifier).toPage(pageLabel);
    } else {
      await onDestinationSelected(pageLabel);
    }
    if (!preserveNavigationFocus || focusNode == null) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (focusNode.context != null && focusNode.canRequestFocus) {
        focusNode.requestFocus();
      }
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final navigationState = ref.watch(navigationStateProvider);
    final navigationItems = navigationState.navigationItems;
    final isMobileView = navigationState.viewMode == ViewMode.mobile;
    final currentIndex = navigationState.currentIndex;
    final showLabel = ref.watch(appSettingProvider).showLabel;
    return Container(
      color: context.colorScheme.surface,
      child: Row(
        children: [
          AnimatedVisibility.sidebar(
            visible: !isMobileView,
            child: _buildBackground(
              context: context,
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (system.isMacOS) const SizedBox(height: 22),
                    const SizedBox(height: 10),
                    if (!system.isMacOS) ...[
                      const ClipRect(child: AppIcon()),
                      const SizedBox(height: 12),
                    ],
                    Expanded(
                      child: ScrollConfiguration(
                        behavior: const HiddenBarScrollBehavior(),
                        child: _SidebarRail(
                          items: navigationItems,
                          currentIndex: currentIndex,
                          showLabel: showLabel,
                          onSelected: (index) {
                            unawaited(
                              _handleToPage(ref, navigationItems[index].label),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    IconButton(
                      tooltip: context.appLocalizations.toggleLabel,
                      onPressed: () {
                        ref
                            .read(appSettingProvider.notifier)
                            .update(
                              (state) =>
                                  state.copyWith(showLabel: !state.showLabel),
                            );
                      },
                      icon: Icon(
                        Symbols.menu,
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: ClipRect(
              child: LayoutBuilder(
                builder: (_, constraints) {
                  _updateSideBarWidth(ref, constraints.maxWidth);
                  return child;
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
