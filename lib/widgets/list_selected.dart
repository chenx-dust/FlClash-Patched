part of 'list.dart';

class CommonSelectedListItem extends StatelessWidget {
  final bool isSelected;
  final bool isEditing;
  final Widget title;
  final VoidCallback onSelected;
  final VoidCallback onPressed;

  const CommonSelectedListItem({
    super.key,
    required this.isSelected,
    required this.onSelected,
    this.isEditing = false,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
        color: Colors.transparent,
        child: CommonCard(
          radius: AppCorner.md,
          type: CommonCardType.filled,
          isSelected: isSelected,
          onPressed: () {
            if (isEditing) {
              onSelected();
              return;
            }
            onPressed();
          },
          child: ListTile(
            minTileHeight: 56,
            minVerticalPadding: 12,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            trailing: SizedBox(
              width: 24,
              height: 24,
              child: CommonCheckBox(
                value: isSelected,
                isCircle: true,
                onChanged: (_) {
                  onSelected();
                },
              ),
            ),
            title: title,
          ),
        ),
      ),
    );
  }
}

class DecorationListItem extends StatelessWidget {
  final Widget title;
  final Widget? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final bool? isSelected;
  final double? horizontalTitleGap;
  final EdgeInsetsGeometry? contentPadding;
  final VoidCallback? onPressed;
  final double? minVerticalPadding;
  final bool invalid;

  const DecorationListItem({
    super.key,
    this.contentPadding,
    required this.title,
    this.leading,
    this.trailing,
    this.subtitle,
    this.isSelected,
    this.onPressed,
    this.horizontalTitleGap,
    this.minVerticalPadding,
    this.invalid = false,
  });

  @override
  Widget build(BuildContext context) {
    final proxyDecorator =
        ProxyDecoratorProvider.of(context)?.isProxyDecorator ?? false;
    final position = ItemPositionProvider.of(context)?.position;
    final isStandalone = position == null;
    final isStart =
        isStandalone ||
        position == ItemPosition.start ||
        position == ItemPosition.startAndEnd;
    final isEnd =
        isStandalone ||
        position == ItemPosition.end ||
        position == ItemPosition.startAndEnd;
    final selected = isSelected == true;
    final borderRadius = AppRadius.vertical(
      top: proxyDecorator || selected || isStart ? AppCorner.md : AppCorner.xs,
      bottom: proxyDecorator || selected || isEnd ? AppCorner.md : AppCorner.xs,
    );
    final card = CommonCard(
      shape: AppShape.of(borderRadius),
      isError: invalid,
      isSelected: isSelected,
      padding: EdgeInsets.zero,
      type: CommonCardType.filled,
      onPressed: proxyDecorator ? null : onPressed,
      child: ListTile(
        leading: leading,
        contentPadding:
            contentPadding ?? const EdgeInsets.only(right: 16, left: 16),
        title: title,
        subtitle: subtitle,
        minVerticalPadding: minVerticalPadding ?? 6,
        minTileHeight: 56,
        horizontalTitleGap: horizontalTitleGap,
        trailing: trailing,
      ),
    );
    if (proxyDecorator || isEnd) {
      return card;
    }
    return Padding(padding: const EdgeInsets.only(bottom: 2), child: card);
  }
}

class SelectedDecorationListItem extends StatelessWidget {
  final bool isSelected;
  final bool isEditing;
  final Widget title;
  final Widget? subtitle;
  final VoidCallback onSelected;
  final VoidCallback onPressed;
  final double? horizontalTitleGap;
  final Widget? leading;
  final bool invalid;
  final double? minVerticalPadding;
  final GestureLongPressStartCallback? onSelectionDragStart;
  final GestureLongPressMoveUpdateCallback? onSelectionDragUpdate;
  final GestureLongPressEndCallback? onSelectionDragEnd;
  final VoidCallback? onSelectionDragCancel;

  const SelectedDecorationListItem({
    super.key,
    required this.isSelected,
    required this.onSelected,
    this.horizontalTitleGap,
    this.isEditing = false,
    this.invalid = false,
    required this.title,
    required this.onPressed,
    this.minVerticalPadding,
    this.subtitle,
    this.leading,
    this.onSelectionDragStart,
    this.onSelectionDragUpdate,
    this.onSelectionDragEnd,
    this.onSelectionDragCancel,
  });

  @override
  Widget build(BuildContext context) {
    return DecorationListItem(
      title: title,
      minVerticalPadding: minVerticalPadding,
      contentPadding: const EdgeInsets.only(left: 16, right: 0),
      isSelected: isSelected,
      invalid: invalid,
      leading: leading,
      horizontalTitleGap: horizontalTitleGap,
      onPressed: () {
        if (isEditing) {
          onSelected();
          return;
        }
        onPressed();
      },
      subtitle: subtitle,
      trailing: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onLongPressStart: onSelectionDragStart,
        onLongPressMoveUpdate: onSelectionDragUpdate,
        onLongPressEnd: onSelectionDragEnd,
        onLongPressCancel: onSelectionDragCancel,
        child: CommonCheckBox(
          value: isSelected,
          isCircle: true,
          onChanged: (_) {
            onSelected();
          },
        ),
      ),
    );
  }
}
