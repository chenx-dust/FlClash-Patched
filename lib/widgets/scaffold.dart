import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/widgets/pop_scope.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';

import 'button.dart';
import 'chip.dart';
import 'focus.dart';
import 'inherited.dart';
import 'tv_layout.dart';

typedef OnKeywordsUpdateCallback = void Function(List<String> keywords);

typedef AppBarSearchStateBuilder =
    AppBarSearchState? Function(AppBarSearchState? state);

class CommonScaffold extends StatefulWidget {
  final AppBar? appBar;
  final Widget body;
  final Color? backgroundColor;
  final String? title;
  final Widget? titleWidget;
  final bool isLoading;
  final List<Widget>? actions;
  final bool? centerTitle;
  final Widget? floatingActionButton;
  final bool? isTV;
  final AppBarEditState? editState;
  final AppBarSearchState? searchState;
  final OnKeywordsUpdateCallback? onKeywordsUpdate;
  final bool? resizeToAvoidBottomInset;

  const CommonScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.backgroundColor,
    this.title,
    this.titleWidget,
    this.actions,
    this.centerTitle,
    this.editState,
    this.isLoading = false,
    this.searchState,
    this.floatingActionButton,
    this.isTV,
    this.onKeywordsUpdate,
    this.resizeToAvoidBottomInset,
  });

  @override
  State<CommonScaffold> createState() => CommonScaffoldState();
}

class CommonScaffoldState extends State<CommonScaffold> {
  static const _normalAppBarKey = ValueKey('normalAppBar');
  static const _searchAppBarKey = ValueKey('searchAppBar');

  late final ValueNotifier<AppBarState> _appBarState;
  final ValueNotifier<bool> _loadingNotifier = ValueNotifier(false);
  final ValueNotifier<bool> _isFabExtendedNotifier = ValueNotifier(true);
  final ValueNotifier<List<String>> _keywordsNotifier = ValueNotifier([]);
  final _textController = TextEditingController();
  final _messengerKey = GlobalKey<ScaffoldMessengerState>();
  ModalRoute<dynamic>? _route;
  bool _isParentRouteCurrent = true;
  bool _isPageActive = true;
  bool _wasActiveMessengerHost = true;

  bool get isActiveMessengerHost =>
      mounted &&
      _isPageActive &&
      _isParentRouteCurrent &&
      (_route?.isCurrent ?? true);

  void showSnackBar(SnackBar snackBar) {
    _messengerKey.currentState
      ?..removeCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _route = ModalRoute.of(context);
    _isParentRouteCurrent = RouteCurrentScope.isCurrentOf(context);
    _isPageActive = PageActivityScope.isActiveOf(context);
    final active = isActiveMessengerHost;
    if (_wasActiveMessengerHost && !active) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !isActiveMessengerHost) {
          _messengerKey.currentState?.removeCurrentSnackBar();
        }
      });
    }
    _wasActiveMessengerHost = active;
  }

  bool get _isSearch {
    return _appBarState.value.searchState?.query != null;
  }

  bool get _isEdit {
    final editState = _appBarState.value.editState;
    if (editState == null) {
      return false;
    }
    return editState.editCount > 0;
  }

  @override
  void initState() {
    super.initState();
    _appBarState = ValueNotifier(
      AppBarState(editState: widget.editState, searchState: widget.searchState),
    );
    _loadingNotifier.value = widget.isLoading;
  }

  Future<void> _updateSearchState(AppBarSearchStateBuilder builder) async {
    _appBarState.value = _appBarState.value.copyWith(
      searchState: builder(_appBarState.value.searchState),
    );
  }

  void handleToSearch() {
    _updateSearchState((state) => state?.copyWith(query: ''));
  }

  Widget _buildSearchingAppBarTheme(Widget child) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    return Theme(
      data: theme.copyWith(
        appBarTheme: theme.appBarTheme.copyWith(
          backgroundColor: colorScheme.surfaceContainerHigh,
          iconTheme: theme.iconTheme.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
          titleTextStyle: theme.textTheme.titleLarge?.copyWith(
            color: colorScheme.onSurface,
          ),
          toolbarTextStyle: theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          hintStyle: theme.textTheme.titleLarge?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
          border: InputBorder.none,
        ),
      ),
      child: child,
    );
  }

  Widget _buildAppBarTransition(Widget child) {
    return AnimatedSwitcher(
      duration: midDuration,
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: KeyedSubtree(
        key: _isSearch ? _searchAppBarKey : _normalAppBarKey,
        child: child,
      ),
    );
  }

  @override
  void didUpdateWidget(CommonScaffold oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.editState != widget.editState) {
      _appBarState.value = _appBarState.value.copyWith(
        editState: widget.editState,
      );
    }
    if (oldWidget.searchState != widget.searchState) {
      final currentSearchState = _appBarState.value.searchState;
      _appBarState.value = _appBarState.value.copyWith(
        searchState: widget.searchState?.copyWith(
          query: currentSearchState?.query,
        ),
      );
    }
    if (oldWidget.isLoading != widget.isLoading) {
      _loadingNotifier.value = widget.isLoading;
    }
  }

  void _handleClearInput() {
    _textController.text = '';
    if (_appBarState.value.searchState != null) {
      _appBarState.value.searchState!.onSearch('');
    }
    _updateSearchState((state) => state?.copyWith(query: ''));
  }

  void handleExitSearching() {
    if (!_isSearch) {
      return;
    }
    _handleClearInput();
    _updateSearchState((state) => state?.copyWith(query: null));
  }

  bool _handleExitAppBarLayer() {
    handleExitSearching();
    if (_isEdit) {
      _appBarState.value.editState?.onExit();
    }
    return false;
  }

  void _popAppBarLayer() {
    if (!_isEdit && !_isSearch) {
      return;
    }
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _appBarState.dispose();
    _textController.dispose();
    _isFabExtendedNotifier.dispose();
    _loadingNotifier.dispose();
    _keywordsNotifier.dispose();
    super.dispose();
  }

  void addKeyword(String keyword) {
    final isContains = _keywordsNotifier.value.contains(keyword);
    if (isContains) return;
    final keywords = List<String>.from(_keywordsNotifier.value)..add(keyword);
    _keywordsNotifier.value = keywords;
  }

  void _deleteKeyword(String keyword) {
    final isContains = _keywordsNotifier.value.contains(keyword);
    if (!isContains) return;
    final keywords = List<String>.from(_keywordsNotifier.value)
      ..remove(keyword);
    _keywordsNotifier.value = keywords;
  }

  Widget? _buildLeading(VoidCallback? backAction) {
    if (_isEdit) {
      return IconButton(
        tooltip: context.appLocalizations.close,
        onPressed: _popAppBarLayer,
        icon: const Icon(Symbols.close),
      );
    }
    if (_isSearch) {
      return IconButton(
        tooltip: context.appLocalizations.back,
        onPressed: _popAppBarLayer,
        icon: const Icon(Symbols.arrow_back),
      );
    }
    return backAction != null
        ? BackButton(
            onPressed: () {
              if (!mounted) {
                return;
              }
              backAction();
            },
          )
        : null;
  }

  Widget _buildTitle(AppBarSearchState? startState) {
    final appLocalizations = context.appLocalizations;
    final query = startState?.query ?? '';
    final isInvalidRegex =
        startState?.useRegex == true &&
        query.isNotEmpty &&
        !SearchMatcher.isValidRegex(query);
    return _isSearch
        ? TextField(
            autofocus: true,
            controller: _textController,
            inputFormatters: TextInputLimits.limit(TextInputLimits.search),
            style: context.textTheme.titleLarge?.copyWith(
              color: isInvalidRegex ? context.colorScheme.error : null,
            ),
            onChanged: (value) {
              if (startState != null) {
                startState.onSearch(value);
              }
              _updateSearchState((state) => state?.copyWith(query: value));
            },
            decoration: InputDecoration(hintText: appLocalizations.search),
          )
        : _isEdit
        ? Text(
            appLocalizations.selectedCountTitle(
              '${_appBarState.value.editState?.editCount ?? 0}',
            ),
          )
        : widget.titleWidget ?? Text(widget.title!);
  }

  void _toggleRegexSearch(AppBarSearchState searchState) {
    final useRegex = !searchState.useRegex;
    searchState.onRegexChange?.call(useRegex);
    _updateSearchState((state) => state?.copyWith(useRegex: useRegex));
  }

  Widget _buildRegexSearchButton(AppBarSearchState searchState) {
    final button = IconButton(
      tooltip: context.appLocalizations.regexSearch,
      onPressed: () => _toggleRegexSearch(searchState),
      icon: Icon(
        Symbols.regular_expression,
        fill: searchState.useRegex ? 1 : 0,
      ),
    );
    return searchState.useRegex
        ? IconButtonTheme(
            data: IconButtonThemeData(
              style: IconButton.styleFrom(
                backgroundColor: context.colorScheme.secondaryContainer,
                foregroundColor: context.colorScheme.onSecondaryContainer,
              ),
            ),
            child: button,
          )
        : button;
  }

  Widget _buildTvFloatingActionButton() {
    return FabFocusOutline(
      child: IconTheme.merge(
        data: const IconThemeData(fill: 1, opticalSize: 24),
        child: widget.floatingActionButton!,
      ),
    );
  }

  List<Widget> _buildActions(
    AppBarSearchState? searchState,
    List<Widget> actions,
    bool isTV,
  ) {
    if (_isSearch) {
      return genActions([
        if (_textController.text.isNotEmpty)
          IconButton(
            tooltip: context.appLocalizations.clear,
            onPressed: _handleClearInput,
            icon: const Icon(Symbols.close),
          ),
        if (searchState?.onRegexChange != null)
          _buildRegexSearchButton(searchState!),
      ]);
    }
    return genActions([
      if (isTV && widget.floatingActionButton != null) ...[
        FocusTraversalOrder(
          order: const PrimaryFocusOrder(),
          child: SizedBox(
            height: 48,
            child: CommonScaffoldFabExtendedProvider(
              isExtended: true,
              child: _buildTvFloatingActionButton(),
            ),
          ),
        ),
        const SizedBox(width: 4),
      ],
      if (searchState != null && widget.searchState?.autoAddSearch == true)
        IconButton(
          tooltip: context.appLocalizations.search,
          onPressed: () {
            _updateSearchState((state) => state?.copyWith(query: ''));
          },
          icon: const Icon(Symbols.search),
        ),
      ...actions,
    ]);
  }

  Widget _buildAppBarWrap(Widget child) {
    final appBar = _isSearch ? _buildSearchingAppBarTheme(child) : child;
    if (_isEdit || _isSearch) {
      return BackLayerScope(onBack: _handleExitAppBarLayer, child: appBar);
    }
    return appBar;
  }

  PreferredSizeWidget _buildAppBar(VoidCallback? backAction, bool isTV) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(kToolbarHeight),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          widget.appBar ??
              ValueListenableBuilder<AppBarState>(
                valueListenable: _appBarState,
                builder: (_, state, _) {
                  return _buildAppBarTransition(
                    _buildAppBarWrap(
                      AppBar(
                        automaticallyImplyLeading: backAction != null
                            ? false
                            : true,
                        animateColor: true,
                        backgroundColor: _isSearch
                            ? null
                            : Theme.of(context).colorScheme.surface,
                        surfaceTintColor: Colors.transparent,
                        centerTitle: widget.centerTitle ?? false,
                        leading: _buildLeading(backAction),
                        title: _buildTitle(state.searchState),
                        actions: _buildActions(
                          state.searchState,
                          state.actions.isNotEmpty
                              ? state.actions
                              : widget.actions ?? [],
                          isTV,
                        ),
                      ),
                    ),
                  );
                },
              ),
          ValueListenableBuilder(
            valueListenable: _loadingNotifier,
            builder: (_, value, _) {
              return value == true
                  ? const LinearProgressIndicator()
                  : Container();
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return withTvLayout(context, isTV: widget.isTV, builder: _buildScaffold);
  }

  Widget _buildScaffold(BuildContext context, bool isTV) {
    assert(
      widget.appBar != null ||
          widget.title != null ||
          widget.titleWidget != null,
    );
    final backActionProvider = CommonScaffoldBackActionProvider.of(context);
    final bottomInset = BottomInsetScope.of(context);
    final hasFab = !isTV && widget.floatingActionButton != null;
    final body = SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isTV &&
              widget.appBar != null &&
              widget.floatingActionButton != null)
            Padding(
              padding: const EdgeInsets.all(16),
              child: FocusTraversalOrder(
                order: const PrimaryFocusOrder(),
                child: CommonScaffoldFabExtendedProvider(
                  isExtended: true,
                  child: _buildTvFloatingActionButton(),
                ),
              ),
            ),
          ValueListenableBuilder(
            valueListenable: _keywordsNotifier,
            builder: (_, keywords, _) {
              if (widget.onKeywordsUpdate != null) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  widget.onKeywordsUpdate!(keywords);
                });
              }
              if (keywords.isEmpty) {
                return const SizedBox();
              }
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: Wrap(
                  runSpacing: 8,
                  spacing: 8,
                  children: [
                    for (final keyword in keywords)
                      CommonChip(
                        label: keyword,
                        onDeleted: () {
                          _deleteKeyword(keyword);
                        },
                      ),
                  ],
                ),
              );
            },
          ),
          Expanded(child: widget.body),
        ],
      ),
    );
    final fabChild = ValueListenableBuilder<bool>(
      valueListenable: _isFabExtendedNotifier,
      builder: (_, isExtended, child) {
        return CommonScaffoldFabExtendedProvider(
          isExtended: isExtended,
          child: child!,
        );
      },
      child: IconTheme.merge(
        data: const IconThemeData(fill: 1, opticalSize: 24),
        child: widget.floatingActionButton ?? const SizedBox.shrink(),
      ),
    );
    return ScaffoldMessenger(
      key: _messengerKey,
      child: Scaffold(
        appBar: _buildAppBar(backActionProvider?.backAction, isTV),
        body: NotificationListener<UserScrollNotification>(
          child: hasFab
              ? BottomInsetScope(
                  inset:
                      bottomInset + BottomInsetScope.floatingActionButtonInset,
                  child: body,
                )
              : body,
          onNotification: (notification) {
            if (notification.direction == ScrollDirection.reverse) {
              _isFabExtendedNotifier.value = false;
            } else if (notification.direction == ScrollDirection.forward) {
              _isFabExtendedNotifier.value = true;
            }
            return true;
          },
        ),
        resizeToAvoidBottomInset: widget.resizeToAvoidBottomInset,
        backgroundColor: widget.backgroundColor,
        floatingActionButton: hasFab
            ? bottomInset > 0
                  ? Padding(
                      padding: EdgeInsets.only(bottom: bottomInset),
                      child: fabChild,
                    )
                  : fabChild
            : null,
      ),
    );
  }
}

List<Widget> genActions(List<Widget> actions, {double? space}) {
  return <Widget>[
    ...actions.separated(SizedBox(width: space ?? 4)),
    const SizedBox(width: 8),
  ];
}

class BaseScaffold extends StatelessWidget {
  final String title;
  final List<Widget> actions;
  final Widget body;

  const BaseScaffold({
    super.key,
    required this.title,
    this.actions = const [],
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return CommonScaffold(body: body, title: title, actions: actions);
  }
}
