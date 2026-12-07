import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:fl_clash/common/common.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

typedef PopupAnchorResolver = Rect? Function();

typedef PopupOpen = void Function({Offset offset, BuildContext? targetContext});

const _screenMargin = 16.0;

const _anchorOverlap = 8.0;

const _avoidGap = 8.0;

enum PopupPlacement { overAnchorEnd, belowPoint }

const _cardInset = 8.0;

const _itemRadius = AppCorner.md;

const _cardRadius = _itemRadius + _cardInset;

const _itemIconSize = 20.0;

const _itemPadding = EdgeInsets.symmetric(horizontal: 12, vertical: 12);

const _itemArrowPadding = EdgeInsets.only(
  left: 12,
  top: 12,
  bottom: 12,
  right: 8,
);

class CommonPopupRoute<T> extends PopupRoute<T> {
  CommonPopupRoute({
    required this.builder,
    required this.anchorOf,
    required this.barrierLabel,
    this.placement = PopupPlacement.overAnchorEnd,
    this.avoid,
    super.requestFocus,
  });

  final WidgetBuilder builder;
  final PopupAnchorResolver anchorOf;
  final PopupPlacement placement;

  /// A rect the popup keeps clear of when there is room above or below it.
  final Rect? avoid;

  @override
  final String? barrierLabel;

  @override
  Color? get barrierColor => null;

  @override
  bool get barrierDismissible => true;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 180);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 120);

  void _handleDismiss() {
    if (isCurrent) {
      navigator?.pop();
    }
  }

  static void closeAll(BuildContext context) {
    Navigator.of(context).popUntil((route) => route is! CommonPopupRoute);
  }

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return builder(context);
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return _PopupTransition(
      animation: animation,
      anchorOf: anchorOf,
      placement: placement,
      avoid: avoid,
      onDismiss: _handleDismiss,
      child: child,
    );
  }
}

VoidCallback showCommonPopupOverlay({
  required BuildContext context,
  required PopupAnchorResolver anchorOf,
  required Widget Function(BuildContext, VoidCallback) builder,
  required VoidCallback onDismiss,
  Rect? avoid,
}) {
  late OverlayEntry entry;
  late LocalHistoryEntry history;
  var closed = false;
  void dismiss() {
    if (closed) return;
    closed = true;
    history.remove();
    entry.remove();
    entry.dispose();
    onDismiss();
  }

  history = LocalHistoryEntry(onRemove: dismiss);
  entry = OverlayEntry(
    builder: (context) => TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: context.motionDuration(const Duration(milliseconds: 180)),
      builder: (_, value, child) => _PopupTransition(
        animation: AlwaysStoppedAnimation(value),
        anchorOf: anchorOf,
        placement: PopupPlacement.belowPoint,
        avoid: avoid,
        consumeOutsideTaps: false,
        onDismiss: dismiss,
        child: child!,
      ),
      child: builder(context, dismiss),
    ),
  );
  Overlay.of(context).insert(entry);
  ModalRoute.of(context)?.addLocalHistoryEntry(history);
  return dismiss;
}

class _PopupTransition extends StatelessWidget {
  const _PopupTransition({
    required this.animation,
    required this.anchorOf,
    required this.placement,
    required this.avoid,
    required this.onDismiss,
    required this.child,
    this.consumeOutsideTaps = true,
  });

  final Animation<double> animation;
  final PopupAnchorResolver anchorOf;
  final PopupPlacement placement;
  final Rect? avoid;
  final VoidCallback onDismiss;
  final Widget child;
  final bool consumeOutsideTaps;

  @override
  Widget build(BuildContext context) {
    final alignment = placement == PopupPlacement.belowPoint
        ? Alignment.topLeft
        : Alignment.topRight;
    final disableAnimations = context.disableAnimations;
    final fade = disableAnimations
        ? const AlwaysStoppedAnimation(1.0)
        : animation.drive(CurveTween(curve: Curves.easeOut));
    final scale = disableAnimations
        ? const AlwaysStoppedAnimation(1.0)
        : animation.drive(CurveTween(curve: Easing.emphasizedDecelerate));
    return Stack(
      children: [
        if (consumeOutsideTaps)
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              excludeFromSemantics: true,
              onTap: onDismiss,
            ),
          ),
        _PopupAnchorTracker(
          anchorOf: anchorOf,
          builder: (anchor, safeInsets, child) => CustomSingleChildLayout(
            delegate: _PopupLayoutDelegate(
              anchor: anchor,
              safeInsets: safeInsets,
              placement: placement,
              avoid: avoid,
            ),
            child: child,
          ),
          child: FadeTransition(
            opacity: fade,
            child: ScaleTransition(
              alignment: alignment,
              scale: scale,
              child: SlideTransition(
                position: scale.drive(
                  Tween(begin: const Offset(0, -0.02), end: Offset.zero),
                ),
                child: TapRegion(
                  enabled: !consumeOutsideTaps,
                  onTapOutside: (_) => onDismiss(),
                  child: child,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PopupAnchorTracker extends StatefulWidget {
  const _PopupAnchorTracker({
    required this.anchorOf,
    required this.builder,
    required this.child,
  });

  final PopupAnchorResolver anchorOf;
  final Widget Function(Rect anchor, EdgeInsets safeInsets, Widget child)
  builder;
  final Widget child;

  @override
  State<_PopupAnchorTracker> createState() => _PopupAnchorTrackerState();
}

class _PopupAnchorTrackerState extends State<_PopupAnchorTracker> {
  Rect? _anchor;
  bool _syncScheduled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scheduleSync();
  }

  void _scheduleSync() {
    if (_syncScheduled) {
      return;
    }
    _syncScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _syncScheduled = false;
      if (!mounted) {
        return;
      }
      final anchor = widget.anchorOf();
      if (anchor == null || anchor == _anchor) {
        return;
      }
      setState(() {
        _anchor = anchor;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.of(context).padding;
    final anchor = _anchor ??= widget.anchorOf() ?? Rect.zero;
    return widget.builder(anchor, padding, widget.child);
  }
}

class _PopupLayoutDelegate extends SingleChildLayoutDelegate {
  const _PopupLayoutDelegate({
    required this.anchor,
    required this.safeInsets,
    required this.placement,
    this.avoid,
  });

  final Rect anchor;
  final EdgeInsets safeInsets;
  final PopupPlacement placement;
  final Rect? avoid;

  EdgeInsets get _insets => safeInsets + const EdgeInsets.all(_screenMargin);

  @override
  Size getSize(BoxConstraints constraints) => constraints.biggest;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    final insets = _insets;
    return BoxConstraints.loose(
      Size(
        math.max(0.0, constraints.maxWidth - insets.horizontal),
        math.max(0.0, constraints.maxHeight - insets.vertical),
      ),
    );
  }

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final insets = _insets;
    final maxX = size.width - insets.right - childSize.width;
    final maxY = size.height - insets.bottom - childSize.height;
    final (x, y) = switch (placement) {
      PopupPlacement.overAnchorEnd => (
        anchor.right - childSize.width,
        anchor.top - _anchorOverlap,
      ),
      PopupPlacement.belowPoint => (
        anchor.left,
        _yBelowPoint(childSize.height, insets.top, maxY),
      ),
    };
    return Offset(
      x.clamp(insets.left, math.max(insets.left, maxX)),
      y.clamp(insets.top, math.max(insets.top, maxY)),
    );
  }

  double _yBelowPoint(double height, double minY, double maxY) {
    final avoid = this.avoid;
    if (avoid != null) {
      final above = avoid.top - _avoidGap - height;
      if (above >= minY) {
        return above;
      }
      final below = avoid.bottom + _avoidGap;
      if (below <= maxY) {
        return below;
      }
    }
    if (anchor.bottom > maxY && anchor.top - height >= minY) {
      return anchor.top - height;
    }
    return anchor.bottom;
  }

  @override
  bool shouldRelayout(_PopupLayoutDelegate oldDelegate) {
    return oldDelegate.anchor != anchor ||
        oldDelegate.safeInsets != safeInsets ||
        oldDelegate.placement != placement ||
        oldDelegate.avoid != avoid;
  }
}

class CommonPopupBox extends StatefulWidget {
  const CommonPopupBox({
    super.key,
    required this.targetBuilder,
    required this.popupBuilder,
  });

  final Widget Function(PopupOpen open) targetBuilder;

  final WidgetBuilder popupBuilder;

  @override
  State<CommonPopupBox> createState() => _CommonPopupBoxState();
}

class _CommonPopupBoxState extends State<CommonPopupBox> {
  Rect? _anchorOf(Offset offset, BuildContext? targetContext) {
    final renderContext = targetContext ?? context;
    if (!mounted || !renderContext.mounted) {
      return null;
    }
    final renderBox = renderContext.findRenderObject() as RenderBox?;
    if (renderBox == null || !renderBox.attached || !renderBox.hasSize) {
      return null;
    }
    final navigatorBox =
        Navigator.maybeOf(context)?.context.findRenderObject() as RenderBox?;
    final origin = renderBox.localToGlobal(Offset.zero, ancestor: navigatorBox);
    return (origin & renderBox.size).shift(offset);
  }

  void _open({Offset offset = Offset.zero, BuildContext? targetContext}) {
    Navigator.of(context).push(
      CommonPopupRoute<void>(
        barrierLabel: MaterialLocalizations.of(
          context,
        ).modalBarrierDismissLabel,
        builder: (context) => widget.popupBuilder(context),
        anchorOf: () => _anchorOf(offset, targetContext),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return widget.targetBuilder(_open);
  }
}

class _MenuStep {
  const _MenuStep({
    required this.index,
    required this.top,
    required this.ownerWidth,
  });

  final int index;
  final double top;
  final double ownerWidth;
}

class _MenuLevel {
  const _MenuLevel({
    required this.items,
    required this.top,
    required this.fromWidth,
    required this.minWidth,
    required this.maxWidth,
    this.owner,
  });

  final List<CommonPopupMenuItem> items;
  final CommonPopupMenuItem? owner;
  final double top;
  final double fromWidth;
  final double minWidth;
  final double maxWidth;
}

class CommonPopupMenuItem {
  const CommonPopupMenuItem({
    required this.label,
    this.icon,
    this.trailing,
    this.onPressed,
    this.danger = false,
    this.checked = false,
    this.keepOpen = false,
    this.subItems = const [],
  });

  final String label;
  final IconData? icon;
  final String? trailing;
  final VoidCallback? onPressed;
  final bool danger;
  final bool checked;
  final bool keepOpen;
  final List<CommonPopupMenuItem> subItems;
}

class CommonPopupMenu extends StatefulWidget {
  const CommonPopupMenu({
    super.key,
    required this.items,
    this.minWidth = 160,
    this.maxWidth = 280,
    this.onDismiss,
  });

  final List<CommonPopupMenuItem> items;
  final double minWidth;
  final double maxWidth;
  final VoidCallback? onDismiss;

  @override
  State<CommonPopupMenu> createState() => _CommonPopupMenuState();
}

class _CommonPopupMenuState extends State<CommonPopupMenu>
    with SingleTickerProviderStateMixin {
  static const _levelWidthScale = 1.12;
  static const _levelScaleStep = 0.05;
  static const _levelScrimStep = 0.06;
  static const _activeElevation = 3.0;
  static const _levelElevationStep = 2.0;
  static const _minElevation = 1.0;
  static final _arrowTween = Tween(begin: 0.0, end: 0.25);

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
    reverseDuration: const Duration(milliseconds: 150),
    value: 1,
  );

  late final CurvedAnimation _expand = CurvedAnimation(
    parent: _controller,
    curve: Easing.emphasizedDecelerate,
    reverseCurve: Easing.emphasizedAccelerate,
  );

  late final CurvedAnimation _container = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0, 0.4, curve: Easing.emphasizedDecelerate),
    reverseCurve: const Interval(0, 0.4, curve: Easing.emphasizedAccelerate),
  );

  late final CurvedAnimation _content = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.4, 1, curve: Curves.easeOut),
    reverseCurve: const Interval(0.4, 1, curve: Curves.easeInOut),
  );

  late final CurvedAnimation _recedeScale = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0, 0.45, curve: Easing.emphasizedDecelerate),
    reverseCurve: const Interval(0.55, 1, curve: Curves.easeInCubic),
  );

  late final CurvedAnimation _recedeScrim = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.25, 1, curve: Curves.easeOut),
    reverseCurve: const Interval(0, 0.75, curve: Curves.easeIn),
  );

  final List<_MenuStep> _path = [];
  bool _closing = false;

  @override
  void initState() {
    super.initState();
    _controller.addStatusListener(_handleStatusChanged);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _controller.duration = context.motionDuration(
      const Duration(milliseconds: 260),
    );
    _controller.reverseDuration = context.motionDuration(
      const Duration(milliseconds: 150),
    );
  }

  @override
  void dispose() {
    _expand.dispose();
    _container.dispose();
    _content.dispose();
    _recedeScale.dispose();
    _recedeScrim.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _handleStatusChanged(AnimationStatus status) {
    if (status != AnimationStatus.dismissed || !_closing || _path.isEmpty) {
      return;
    }
    _closing = false;
    setState(() {
      _path.removeLast();
      _controller.value = 1;
    });
  }

  List<_MenuLevel> _resolveLevels() {
    final rootWidth = math.min(widget.minWidth, widget.maxWidth);
    final levels = [
      _MenuLevel(
        items: widget.items,
        top: 0,
        fromWidth: rootWidth,
        minWidth: rootWidth,
        maxWidth: widget.maxWidth,
      ),
    ];
    var items = widget.items;
    for (final step in _path) {
      if (step.index >= items.length) {
        break;
      }
      final item = items[step.index];
      if (item.subItems.isEmpty) {
        break;
      }
      final fromWidth = math.max(step.ownerWidth, levels.last.minWidth);
      final minWidth = fromWidth * _levelWidthScale;
      levels.add(
        _MenuLevel(
          items: item.subItems,
          owner: item,
          top: math.max(0, step.top - _cardInset),
          fromWidth: fromWidth,
          minWidth: minWidth,
          maxWidth: math.max(minWidth, widget.maxWidth),
        ),
      );
      items = item.subItems;
    }
    return levels;
  }

  Animation<double> _progressOf(bool expanding) =>
      expanding ? _expand : kAlwaysCompleteAnimation;

  Animation<double> _containerProgressOf(bool expanding) =>
      expanding ? _container : kAlwaysCompleteAnimation;

  Animation<double> _contentProgressOf(bool expanding) =>
      expanding ? _content : kAlwaysCompleteAnimation;

  double _elevationOf(int depth) {
    return math.max(
      _minElevation,
      _activeElevation - depth * _levelElevationStep,
    );
  }

  void _push(BuildContext itemContext, int index) {
    final itemBox = itemContext.findRenderObject() as RenderBox?;
    final stackBox = context.findRenderObject() as RenderBox?;
    final placed =
        itemBox != null &&
        stackBox != null &&
        itemBox.hasSize &&
        stackBox.hasSize;
    _closing = false;
    setState(() {
      _path.add(
        _MenuStep(
          index: index,
          top: placed
              ? itemBox.localToGlobal(Offset.zero, ancestor: stackBox).dy
              : 0,
          ownerWidth: placed
              ? itemBox.size.width + 2 * _cardInset
              : widget.minWidth,
        ),
      );
    });
    _controller.forward(from: 0);
  }

  void _pop() {
    if (_path.isEmpty || _closing) {
      return;
    }
    _closing = true;
    _controller.reverse();
  }

  void _select(VoidCallback onPressed) {
    final dismiss = widget.onDismiss;
    if (dismiss != null) {
      dismiss();
    } else {
      Navigator.of(context).pop();
    }
    onPressed();
  }

  Widget _buildRow(
    BuildContext context, {
    required CommonPopupMenuItem item,
    required VoidCallback? onTap,
    Animation<double>? arrowTurns,
  }) {
    final colorScheme = context.colorScheme;
    final enabled = onTap != null;
    final color = item.danger ? colorScheme.error : colorScheme.onSurface;
    final foregroundColor = enabled ? color : color.opacity30;
    Widget? arrow;
    if (item.subItems.isNotEmpty) {
      arrow = Icon(
        Symbols.chevron_right,
        size: _itemIconSize,
        color: foregroundColor,
      );
      if (arrowTurns != null) {
        arrow = RotationTransition(turns: arrowTurns, child: arrow);
      }
    }
    final child = InkWell(
      customBorder: const RoundedSuperellipseBorder(
        borderRadius: BorderRadius.all(Radius.circular(_itemRadius)),
      ),
      onTap: onTap,
      hoverColor: item.danger ? colorScheme.error.opacity10 : null,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Padding(
          padding: arrow != null ? _itemArrowPadding : _itemPadding,
          child: Row(
            children: [
              if (item.icon != null) ...[
                Icon(item.icon, size: _itemIconSize, color: foregroundColor),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: foregroundColor,
                  ),
                ),
              ),
              if (item.trailing case final trailing?) ...[
                const SizedBox(width: 12),
                Text(
                  trailing,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: enabled
                        ? colorScheme.onSurfaceVariant
                        : colorScheme.onSurfaceVariant.opacity30,
                  ),
                ),
              ],
              if (item.checked) ...[
                const SizedBox(width: 8),
                Icon(
                  Symbols.check,
                  size: _itemIconSize,
                  color: foregroundColor,
                ),
              ],
              if (arrow != null) ...[const SizedBox(width: 8), arrow],
            ],
          ),
        ),
      ),
    );
    return Semantics(
      button: true,
      enabled: enabled,
      checked: item.checked ? true : null,
      child: child,
    );
  }

  Widget _buildItem(BuildContext context, CommonPopupMenuItem item, int index) {
    if (item.subItems.isNotEmpty) {
      return Builder(
        builder: (itemContext) => _buildRow(
          itemContext,
          item: item,
          onTap: () => _push(itemContext, index),
        ),
      );
    }
    final onPressed = item.onPressed;
    return _buildRow(
      context,
      item: item,
      onTap: onPressed == null
          ? null
          : item.keepOpen
          ? onPressed
          : () => _select(onPressed),
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required double minWidth,
    required double maxWidth,
    required double elevation,
    required double radius,
    required Widget child,
  }) {
    return Card(
      elevation: elevation,
      margin: EdgeInsets.zero,
      color: context.colorScheme.surfaceContainer,
      clipBehavior: Clip.antiAlias,
      shape: AppShape.all(radius),
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: minWidth, maxWidth: maxWidth),
        child: Padding(
          padding: const EdgeInsets.all(_cardInset),
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: IntrinsicWidth(child: child),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    _MenuLevel level, {
    required bool expanding,
  }) {
    final items = [
      for (var index = 0; index < level.items.length; index++)
        _buildItem(context, level.items[index], index),
    ];
    final owner = level.owner;
    if (owner == null) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: items,
      );
    }
    final progress = _progressOf(expanding);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildRow(
          context,
          item: owner,
          onTap: _pop,
          arrowTurns: progress.drive(_arrowTween),
        ),
        SizeTransition(
          sizeFactor: progress,
          alignment: Alignment.topCenter,
          child: FadeTransition(
            opacity: _contentProgressOf(expanding),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [const Divider(height: 1, thickness: 1), ...items],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActiveLevel(BuildContext context, _MenuLevel level) {
    final progress = _containerProgressOf(level.owner != null);
    return AnimatedBuilder(
      animation: progress,
      builder: (context, child) {
        final value = progress.value;
        return _buildCard(
          context,
          minWidth: lerpDouble(level.fromWidth, level.minWidth, value)!,
          maxWidth: lerpDouble(level.fromWidth, level.maxWidth, value)!,
          elevation: _activeElevation * value,
          radius: lerpDouble(_itemRadius + _cardInset, _cardRadius, value)!,
          child: child!,
        );
      },
      child: _buildContent(context, level, expanding: level.owner != null),
    );
  }

  void _popTo(int levelIndex) {
    if (_closing || levelIndex >= _path.length) {
      return;
    }
    if (levelIndex < _path.length - 1) {
      setState(() => _path.length = levelIndex + 1);
    }
    _pop();
  }

  Widget _buildRecedingLevel(
    BuildContext context,
    _MenuLevel level, {
    required int index,
    required int depth,
    required double origin,
  }) {
    final scrim = context.colorScheme.scrim;
    return ExcludeSemantics(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final scaleDistance = depth - (1 - _recedeScale.value);
          final scrimDistance = depth - (1 - _recedeScrim.value);
          final scale = math.max(0.0, 1 - _levelScaleStep * scaleDistance);
          return Transform(
            transform: Matrix4.diagonal3Values(scale, scale, 1),
            alignment: Alignment.topRight,
            origin: Offset(0, origin),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _popTo(index),
              child: DecoratedBox(
                position: DecorationPosition.foreground,
                decoration: ShapeDecoration(
                  color: scrim.withValues(
                    alpha: math.min(1.0, _levelScrimStep * scrimDistance),
                  ),
                  shape: const RoundedSuperellipseBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(_cardRadius),
                    ),
                  ),
                ),
                child: child,
              ),
            ),
          );
        },
        child: IgnorePointer(
          child: RepaintBoundary(
            child: _buildCard(
              context,
              minWidth: level.minWidth,
              maxWidth: level.maxWidth,
              elevation: _elevationOf(depth),
              radius: _cardRadius,
              child: _buildContent(context, level, expanding: false),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final levels = _resolveLevels();
    final topIndex = levels.length - 1;
    return PopScope(
      canPop: topIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _pop();
        }
      },
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          for (var index = 0; index <= topIndex; index++)
            Padding(
              key: ValueKey(index),
              padding: EdgeInsets.only(top: levels[index].top),
              child: index == topIndex
                  ? _buildActiveLevel(context, levels[index])
                  : _buildRecedingLevel(
                      context,
                      levels[index],
                      index: index,
                      depth: topIndex - index,
                      origin:
                          levels[index + 1].top +
                          _cardInset -
                          levels[index].top,
                    ),
            ),
        ],
      ),
    );
  }
}
