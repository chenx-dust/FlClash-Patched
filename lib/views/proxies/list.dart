import 'dart:async';
import 'dart:math';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sliver_tools/sliver_tools.dart';

import 'card.dart';
import 'common.dart';

typedef GroupNameProxiesMap = Map<String, List<Proxy>>;

const _enterStaggerLimit = 8;
const _enterStaggerStep = Duration(milliseconds: 20);
const _enterSlideBase = 32.0;
const _enterSlideStep = 8.0;
const _listHeaderFadeHeight = 22.0;
const _listHeaderFadeOverflow = 8.0;
final _enterWindow = commonDuration + _enterStaggerStep * _enterStaggerLimit;

class ProxiesListView extends ConsumerStatefulWidget {
  const ProxiesListView({super.key});

  @override
  ConsumerState<ProxiesListView> createState() => ProxiesListViewState();
}

class ProxiesListViewState extends ConsumerState<ProxiesListView> {
  final _controller = ScrollController();
  GroupOffsets _groupOffsets = GroupOffsets.empty;
  double containerHeight = 0;
  String? _enterGroupName;
  Timer? _enterTimer;
  Object? _lastFocus;

  @override
  void dispose() {
    _stopEnterAnimated();
    _controller.dispose();
    super.dispose();
  }

  void _startEnterAnimated(String groupName) {
    _enterTimer?.cancel();
    _enterGroupName = groupName;
    _enterTimer = Timer(_enterWindow, _stopEnterAnimated);
  }

  void _stopEnterAnimated() {
    _enterTimer?.cancel();
    _enterTimer = null;
    _enterGroupName = null;
  }

  void _handleChange(Set<String> currentUnfoldSet, String groupName) {
    _autoScrollToGroup(groupName);
    final tempUnfoldSet = Set<String>.from(currentUnfoldSet);
    if (tempUnfoldSet.contains(groupName)) {
      tempUnfoldSet.remove(groupName);
      _stopEnterAnimated();
    } else {
      tempUnfoldSet.add(groupName);
      _startEnterAnimated(groupName);
    }
    ref
        .read(proxiesActionProvider.notifier)
        .updateCurrentUnfoldSet(tempUnfoldSet);
  }

  GroupOffsets _getGroupOffsets({
    required List<Group> groups,
    required int columns,
    required Set<String> currentUnfoldSet,
    required ProxyCardType cardType,
    required ProxiesListHeaderStyle listHeaderStyle,
  }) {
    final offsets = <double>[];
    final rowExtent = getItemHeight(cardType) + 8;
    var currentOffset = 0.0;
    for (final group in groups) {
      offsets.add(currentOffset);
      currentOffset += getListHeaderHeight(listHeaderStyle) + 8;
      if (currentUnfoldSet.contains(group.name)) {
        final rowCount = (group.all.length + columns - 1) ~/ columns;
        currentOffset += rowCount * rowExtent;
      }
    }
    return GroupOffsets(groups, offsets, totalExtent: currentOffset);
  }

  Widget _buildProxyRow({
    required Group group,
    required List<Proxy> proxies,
    required int rowIndex,
    required int columns,
    required ProxyCardType cardType,
  }) {
    final groupName = group.name;
    final enterAnimated = _enterGroupName == groupName;
    final children = proxies.indexed
        .map<Widget>((entry) {
          final (columnIndex, proxy) = entry;
          final card = SizedBox(
            height: getItemHeight(cardType),
            child: ProxyCard(
              testUrl: group.testUrl,
              type: cardType,
              groupType: group.type,
              key: ValueKey('$groupName.${proxy.name}'),
              proxy: proxy,
              groupName: groupName,
            ),
          );
          if (!enterAnimated) {
            return Flexible(child: card);
          }
          final stagger = min(
            rowIndex * columns + columnIndex,
            _enterStaggerLimit,
          );
          return Flexible(
            child: FadeSlideEnterBox(
              delay: _enterStaggerStep * stagger,
              distance: _enterSlideBase + _enterSlideStep * stagger,
              child: card,
            ),
          );
        })
        .fill(columns, filler: (_) => const Flexible(child: SizedBox()))
        .separated(const SizedBox(width: 8));
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
      child: Row(children: children.toList()),
    );
  }

  Widget _buildGroup(
    BuildContext context, {
    required Group group,
    required Set<String> currentUnfoldSet,
    required int columns,
    required ProxyCardType cardType,
    required ProxiesListHeaderStyle listHeaderStyle,
    required bool animate,
  }) {
    final groupName = group.name;
    final isExpand = currentUnfoldSet.contains(groupName);
    final headerHeight = getListHeaderHeight(listHeaderStyle);
    final backgroundHeight = headerHeight + _listHeaderFadeOverflow;
    final fadeStart = 1 - _listHeaderFadeHeight / backgroundHeight;
    final surface = context.colorScheme.surface;
    final rowCount = (group.all.length + columns - 1) ~/ columns;
    final contentExtent = rowCount * (getItemHeight(cardType) + 8);
    final groupStart = _groupOffsets.offsetOf(groupName);
    final animationMilliseconds = 100 + contentExtent * 0.25;
    final animationDuration = context.motionDuration(
      Duration(
        milliseconds: min(animationMilliseconds, isExpand ? 120 : 250).round(),
      ),
    );
    final rows = isExpand
        ? group.all.chunks(columns).toList()
        : const <List<Proxy>>[];
    final proxyList = SliverFixedExtentList(
      itemExtent: getItemHeight(cardType) + 8,
      delegate: SliverChildBuilderDelegate(
        (_, index) => _buildProxyRow(
          group: group,
          proxies: rows[index],
          rowIndex: index,
          columns: columns,
          cardType: cardType,
        ),
        childCount: rows.length,
      ),
    );
    return SliverMainAxisGroup(
      slivers: [
        PinnedHeaderSliver(
          child: Container(
            key: ValueKey('$groupName.headerFade'),
            height: backgroundHeight,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [surface, surface, surface.opacity60, surface.opacity0],
                stops: [0, fadeStart, fadeStart, 1],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
              child: SizedBox(
                height: headerHeight,
                child: _ScrollRangeBuilder(
                  controller: _controller,
                  start: groupStart,
                  end: isExpand ? groupStart + contentExtent : groupStart,
                  builder: (floating) => ListHeader(
                    enterAnimated: false,
                    floating: floating,
                    onScrollToSelected: (groupName) {
                      _scrollToGroupSelected(groupName, columns);
                    },
                    key: ValueKey(groupName),
                    listHeaderStyle: listHeaderStyle,
                    isExpand: isExpand,
                    group: group,
                    onChange: (groupName) {
                      _handleChange(currentUnfoldSet, groupName);
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
        if (animate)
          SliverAnimatedPaintExtent(
            duration: animationDuration,
            curve: Easing.standard,
            child: proxyList,
          )
        else
          proxyList,
      ],
    );
  }

  double _getGroupOffset(String groupName) {
    if (!_controller.hasClients ||
        _controller.position.maxScrollExtent == 0 ||
        _groupOffsets.isEmpty) {
      return 0;
    }
    return _groupOffsets.offsetOf(groupName);
  }

  void _scrollToMakeVisibleWithPadding({
    required double containerHeight,
    required double pixels,
    required double start,
    required double end,
    double padding = 24,
  }) {
    final visibleStart = pixels;
    final visibleEnd = pixels + containerHeight;

    final isElementVisible = start >= visibleStart && end <= visibleEnd;
    if (isElementVisible) {
      return;
    }

    double targetScrollOffset;

    if (end <= visibleStart) {
      targetScrollOffset = start;
    } else if (start >= visibleEnd) {
      targetScrollOffset = end - containerHeight + padding;
    } else {
      final visibleTopPart = end - visibleStart;
      final visibleBottomPart = visibleEnd - start;
      if (visibleTopPart.abs() >= visibleBottomPart.abs()) {
        targetScrollOffset = end - containerHeight + padding;
      } else {
        targetScrollOffset = start;
      }
    }

    targetScrollOffset = targetScrollOffset.clamp(
      _controller.position.minScrollExtent,
      _controller.position.maxScrollExtent,
    );

    _controller.jumpTo(targetScrollOffset);
  }

  void _autoScrollToGroup(String groupName) {
    final pixels = _controller.position.pixels;
    final offset = _getGroupOffset(groupName);
    _scrollToMakeVisibleWithPadding(
      containerHeight: containerHeight,
      pixels: pixels,
      start: offset,
      end:
          offset +
          getListHeaderHeight(
            ref.read(proxiesStyleSettingProvider).listHeaderStyle,
          ),
    );
  }

  void _scrollToGroupSelected(String groupName, int columns) {
    final currentInitOffset = _getGroupOffset(groupName);
    final proxies = _groupOffsets.groupOf(groupName)?.all;
    _jumpTo(
      currentInitOffset +
          8 +
          getScrollToSelectedOffset(
            ref: ref,
            groupName: groupName,
            proxies: proxies ?? [],
            columns: columns,
          ),
    );
  }

  void _jumpTo(double offset) {
    if (mounted && _controller.hasClients) {
      _controller.animateTo(
        offset.clamp(
          _controller.position.minScrollExtent,
          _controller.position.maxScrollExtent,
        ),
        duration: context.motionDuration(const Duration(milliseconds: 300)),
        curve: Curves.easeIn,
      );
    }
  }

  Future<void> delayTestUnfoldedGroups() async {
    final state = ref.read(proxiesListStateProvider);
    final expandedGroups = state.groups.where(
      (group) => state.currentUnfoldSet.contains(group.name),
    );
    await Future.wait(
      expandedGroups.map(
        (group) => ref
            .read(proxiesActionProvider.notifier)
            .delayTest(group.all, group.testUrl),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    return Consumer(
      builder: (_, ref, _) {
        final state = ref.watch(proxiesListStateProvider);
        final focus = ref.watch(proxyFocusProvider);
        final focusChanged = focus != _lastFocus;
        ref.watch(themeSettingProvider.select((state) => state.textScale));
        final proxiesLayout = ref.watch(
          proxiesStyleSettingProvider.select((state) => state.layout),
        );
        final listHeaderStyle = ref.watch(
          proxiesStyleSettingProvider.select((state) => state.listHeaderStyle),
        );
        return NullStatusSwitcher(
          isEmpty: state.groups.isEmpty,
          nullStatus: NullStatus(
            illustration: NullStatusIllustration.proxies,
            label: appLocalizations.nullTip(appLocalizations.proxies),
          ),
          child: LayoutBuilder(
            builder: (_, constraints) {
              final columns = getProxiesColumns(
                max(constraints.maxWidth - 32, 0),
                proxiesLayout,
              );
              _groupOffsets = _getGroupOffsets(
                groups: state.groups,
                currentUnfoldSet: state.currentUnfoldSet,
                columns: columns,
                cardType: state.proxyCardType,
                listHeaderStyle: listHeaderStyle,
              );
              containerHeight = max(constraints.maxHeight - 16, 0);
              if (focusChanged) {
                _lastFocus = focus;
                if (focus != null) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (!mounted || ref.read(proxyFocusProvider) != focus) {
                      return;
                    }
                    final group = _groupOffsets.groupOf(focus.groupName);
                    if (group == null) return;
                    final index = group.all.indexWhere(
                      (proxy) => proxy.name == focus.proxyName,
                    );
                    final row = max(index, 0) ~/ columns;
                    _jumpTo(
                      _groupOffsets.offsetOf(group.name) +
                          row * (getItemHeight(state.proxyCardType) + 8),
                    );
                  });
                }
              }
              return FloatingScrollbar(
                controller: _controller,
                hintBuilder: (fraction) =>
                    _groupOffsets.groupAtFraction(fraction)?.name ?? '',
                child: ScrollConfiguration(
                  behavior: const HiddenBarScrollBehavior(),
                  child: CustomScrollView(
                    key: proxiesListStoreKey,
                    controller: _controller,
                    slivers: [
                      for (final group in state.groups)
                        _buildGroup(
                          context,
                          group: group,
                          currentUnfoldSet: state.currentUnfoldSet,
                          columns: columns,
                          cardType: state.proxyCardType,
                          listHeaderStyle: listHeaderStyle,
                          animate: !focusChanged,
                        ),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: 16 + BottomInsetScope.of(context),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _ScrollRangeBuilder extends StatefulWidget {
  const _ScrollRangeBuilder({
    required this.controller,
    required this.start,
    required this.end,
    required this.builder,
  });

  final ScrollController controller;
  final double start;
  final double end;
  final Widget Function(bool inRange) builder;

  @override
  State<_ScrollRangeBuilder> createState() => _ScrollRangeBuilderState();
}

class _ScrollRangeBuilderState extends State<_ScrollRangeBuilder> {
  late bool _inRange = _computeInRange();

  bool _computeInRange() {
    if (!widget.controller.hasClients) return false;
    final pixels = widget.controller.offset;
    return pixels > widget.start && pixels <= widget.end;
  }

  void _handleScroll() {
    final inRange = _computeInRange();
    if (inRange != _inRange) {
      setState(() => _inRange = inRange);
    }
  }

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_handleScroll);
  }

  @override
  void didUpdateWidget(_ScrollRangeBuilder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_handleScroll);
      widget.controller.addListener(_handleScroll);
    }
    _inRange = _computeInRange();
  }

  @override
  void dispose() {
    widget.controller.removeListener(_handleScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(_inRange);
}

class ListHeader extends ConsumerStatefulWidget {
  final Group group;

  final Function(String groupName) onChange;
  final Function(String groupName) onScrollToSelected;
  final bool isExpand;

  final bool enterAnimated;
  final bool floating;
  final ProxiesListHeaderStyle listHeaderStyle;

  const ListHeader({
    super.key,
    this.enterAnimated = true,
    this.floating = false,
    this.listHeaderStyle = ProxiesListHeaderStyle.loose,
    required this.group,
    required this.onChange,
    required this.onScrollToSelected,
    required this.isExpand,
  });

  @override
  ConsumerState<ListHeader> createState() => _ListHeaderState();
}

class _ListHeaderState extends ConsumerState<ListHeader> {
  var isLock = false;

  String get icon => widget.group.icon;

  String get emojiIcon => getFirstEmoji(groupName);

  String get groupName => widget.group.name;

  String get groupType => widget.group.type.name;

  bool get isExpand => widget.isExpand;

  EdgeInsets get _contentPadding => switch (widget.listHeaderStyle) {
    ProxiesListHeaderStyle.loose => const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 12,
    ),
    ProxiesListHeaderStyle.standard => const EdgeInsets.symmetric(
      horizontal: 12,
      vertical: 8,
    ),
    ProxiesListHeaderStyle.tight => const EdgeInsets.symmetric(
      horizontal: 8,
      vertical: 6,
    ),
  };

  Future<void> _delayTest() async {
    if (isLock) return;
    isLock = true;
    try {
      await ref
          .read(proxiesActionProvider.notifier)
          .delayTest(widget.group.all, widget.group.testUrl);
    } finally {
      isLock = false;
    }
  }

  void _handleChange(String groupName) {
    widget.onChange(groupName);
  }

  OutlinedBorder get _shape =>
      widget.listHeaderStyle == ProxiesListHeaderStyle.tight
      ? RoundedRectangleBorder(borderRadius: AppRadius.all(AppCorner.xl.ap))
      : AppShape.all(AppCorner.xl.ap);

  @override
  Widget build(BuildContext context) {
    final shadowColor = context.colorScheme.shadow;
    return AnimatedContainer(
      duration: context.motionDuration(commonDuration),
      curve: Easing.emphasizedDecelerate,
      decoration: ShapeDecoration(
        shape: _shape,
        shadows: [
          BoxShadow(
            color: widget.floating
                ? shadowColor.opacity15
                : shadowColor.opacity0,
            blurRadius: 2,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: _buildCard(),
    );
  }

  Widget _buildCard() {
    return CommonCard(
      enterActionsOnRight: true,
      enterAnimated: widget.enterAnimated,
      key: widget.key,
      shape: _shape,
      type: CommonCardType.filled,
      child: Padding(
        padding: _contentPadding,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Row(
                children: [
                  _GroupIcon(src: icon, groupName: groupName),
                  Flexible(
                    child: _GroupSummary(
                      groupName: groupName,
                      groupType: groupType,
                      configuredIcon: icon,
                      listHeaderStyle: widget.listHeaderStyle,
                    ),
                  ),
                ],
              ),
            ),
            _GroupActions(
              isExpand: isExpand,
              onScrollToSelected: () {
                widget.onScrollToSelected(groupName);
              },
              onDelayTest: _delayTest,
              onToggle: () {
                _handleChange(groupName);
              },
            ),
          ],
        ),
      ),
      onPressed: () {
        _handleChange(groupName);
      },
      onLongPress: () async {
        await ref
            .read(proxiesActionProvider.notifier)
            .resetProxySelection(groupName);
      },
    );
  }
}

class _GroupIcon extends ConsumerWidget {
  const _GroupIcon({required this.src, required this.groupName});

  final String src;
  final String groupName;

  bool _shouldUseEmoji(ProxiesIconSource source) {
    final emoji = getFirstEmoji(groupName);
    return switch (source) {
      ProxiesIconSource.standard => src.isEmpty && emoji.isNotEmpty,
      ProxiesIconSource.config => false,
      ProxiesIconSource.emoji => emoji.isNotEmpty,
    };
  }

  Widget _buildIconContent(double size, ProxiesIconSource source) {
    if (_shouldUseEmoji(source)) {
      return EmojiText(
        getFirstEmoji(groupName),
        style: TextStyle(fontSize: size * 0.75, height: 1.2),
      );
    }
    return IconTheme.merge(
      data: IconThemeData(size: size),
      child: CommonTargetIcon(
        src: source == ProxiesIconSource.emoji ? '' : src,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final iconStyle = ref.watch(
      proxiesStyleSettingProvider.select((state) => state.iconStyle),
    );
    final iconSource = ref.watch(
      proxiesStyleSettingProvider.select((state) => state.iconSource),
    );
    return switch (iconStyle) {
      ProxiesIconStyle.standard => LayoutBuilder(
        builder: (_, constraints) {
          return Container(
            margin: const EdgeInsets.only(right: 12),
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                height: constraints.maxHeight,
                width: constraints.maxWidth,
                alignment: Alignment.center,
                padding: EdgeInsets.all(6.ap),
                decoration: ShapeDecoration(
                  color: context.colorScheme.secondaryContainer,
                  shape: AppShape.md,
                ),
                clipBehavior: Clip.antiAlias,
                child: _buildIconContent(
                  constraints.maxHeight - 12.ap,
                  iconSource,
                ),
              ),
            ),
          );
        },
      ),
      ProxiesIconStyle.icon => Container(
        margin: const EdgeInsets.only(left: 2, right: 10),
        child: LayoutBuilder(
          builder: (_, constraints) {
            return _buildIconContent(constraints.maxHeight - 16.ap, iconSource);
          },
        ),
      ),
      ProxiesIconStyle.none => Container(),
    };
  }
}

class _GroupSummary extends StatelessWidget {
  const _GroupSummary({
    required this.groupName,
    required this.groupType,
    required this.configuredIcon,
    required this.listHeaderStyle,
  });

  final String groupName;
  final String groupType;
  final String configuredIcon;
  final ProxiesListHeaderStyle listHeaderStyle;

  TextStyle? _titleStyle(BuildContext context) =>
      listHeaderStyle == ProxiesListHeaderStyle.loose
      ? context.textTheme.titleMedium
      : context.textTheme.titleSmall;

  TextStyle? _labelStyle(BuildContext context) =>
      listHeaderStyle == ProxiesListHeaderStyle.loose
      ? context.textTheme.labelMedium
      : context.textTheme.labelSmall;

  @override
  Widget build(BuildContext context) {
    final info = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(groupType, style: _labelStyle(context)?.toLight),
        Flexible(
          child: _SelectedProxyName(
            groupName: groupName,
            prefix: ' · ',
            style: _labelStyle(context)?.toLight,
          ),
        ),
      ],
    );
    final title = _GroupTitle(
      groupName: groupName,
      configuredIcon: configuredIcon,
      style: _titleStyle(context),
    );
    if (listHeaderStyle == ProxiesListHeaderStyle.tight) {
      return Row(
        children: [
          Flexible(flex: 2, child: title),
          const SizedBox(width: 8),
          Flexible(flex: 3, child: info),
        ],
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title,
        const SizedBox(height: 4),
        Flexible(child: info),
      ],
    );
  }
}

class _GroupTitle extends ConsumerWidget {
  const _GroupTitle({
    required this.groupName,
    required this.configuredIcon,
    required this.style,
  });

  final String groupName;
  final String configuredIcon;
  final TextStyle? style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final props = ref.watch(
      proxiesStyleSettingProvider.select(
        (state) => (state.iconStyle, state.iconSource),
      ),
    );
    final emoji = getFirstEmoji(groupName);
    final usesEmoji =
        props.$1 != ProxiesIconStyle.none &&
        emoji.isNotEmpty &&
        (props.$2 == ProxiesIconSource.emoji ||
            (props.$2 == ProxiesIconSource.standard && configuredIcon.isEmpty));
    final title = usesEmoji
        ? removeLeadingEmoji(groupName).takeFirstValid([groupName])
        : groupName;
    return EmojiText(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: style,
    );
  }
}

class _SelectedProxyName extends ConsumerWidget {
  const _SelectedProxyName({
    required this.groupName,
    this.prefix = '',
    this.style,
  });

  final String groupName;
  final String prefix;
  final TextStyle? style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final proxyName = ref
        .watch(selectedProxyNameProvider(groupName))
        .takeFirstValid([]);
    if (proxyName.isEmpty) {
      return const SizedBox.shrink();
    }
    return EmojiText(
      '$prefix$proxyName',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: style ?? context.textTheme.labelSmall?.toLight,
    );
  }
}

class _GroupActions extends StatelessWidget {
  const _GroupActions({
    required this.isExpand,
    required this.onScrollToSelected,
    required this.onDelayTest,
    required this.onToggle,
  });

  static const _shrinkWrap = ButtonStyle(
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
  );

  final bool isExpand;
  final VoidCallback onScrollToSelected;
  final VoidCallback onDelayTest;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (isExpand) ...[
          IconButton(
            tooltip: context.appLocalizations.scrollToSelected,
            visualDensity: VisualDensity.compact,
            padding: const EdgeInsets.all(2),
            onPressed: onScrollToSelected,
            style: _shrinkWrap,
            iconSize: 19,
            icon: const Icon(Symbols.adjust),
          ),
          const SizedBox(width: 2),
          IconButton(
            tooltip: context.appLocalizations.delayTest,
            iconSize: 20,
            visualDensity: VisualDensity.compact,
            padding: const EdgeInsets.all(2),
            onPressed: onDelayTest,
            style: _shrinkWrap,
            icon: const Icon(Symbols.network_ping),
          ),
          const SizedBox(width: 6),
        ] else
          const SizedBox(width: 6),
        IconButton.filledTonal(
          tooltip: isExpand
              ? context.appLocalizations.showLess
              : context.appLocalizations.showMore,
          visualDensity: VisualDensity.compact,
          padding: const EdgeInsets.all(2),
          iconSize: 24,
          style: _shrinkWrap,
          onPressed: onToggle,
          icon: CommonExpandIcon(expand: isExpand),
        ),
      ],
    );
  }
}
