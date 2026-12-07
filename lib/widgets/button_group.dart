import 'package:fl_clash/common/common.dart';
import 'package:material_ui/material_ui.dart';

@immutable
class ConnectedButtonGroupItem<T> {
  final T value;
  final String label;
  final IconData? icon;

  const ConnectedButtonGroupItem({
    required this.value,
    required this.label,
    this.icon,
  });
}

class ConnectedButtonGroup<T> extends StatelessWidget {
  final List<ConnectedButtonGroupItem<T>> items;
  final T selected;
  final ValueChanged<T> onSelected;
  final bool expand;

  const ConnectedButtonGroup({
    super.key,
    required this.items,
    required this.selected,
    required this.onSelected,
    this.expand = true,
  });

  BorderRadiusGeometry _resolveBorderRadius(
    int index, {
    required bool isSelected,
    required bool isPressed,
  }) {
    final outerRadius = Radius.circular(
      isPressed ? AppCorner.sm : AppCorner.lg,
    );
    final innerRadius = Radius.circular(
      isPressed ? AppCorner.xs : AppCorner.sm,
    );
    if (isSelected || items.length == 1) {
      return BorderRadiusDirectional.all(outerRadius);
    }
    return BorderRadiusDirectional.horizontal(
      start: index == 0 ? outerRadius : innerRadius,
      end: index == items.length - 1 ? outerRadius : innerRadius,
    );
  }

  Widget _buildSegment(BuildContext context, int index) {
    final item = items[index];
    final isSelected = item.value == selected;
    final colorScheme = context.colorScheme;
    final button = Semantics(
      selected: isSelected,
      child: FilledButton(
        onPressed: () {
          if (!isSelected) {
            onSelected(item.value);
          }
        },
        style:
            FilledButton.styleFrom(
              backgroundColor: isSelected
                  ? colorScheme.secondary
                  : colorScheme.secondaryContainer,
              foregroundColor: isSelected
                  ? colorScheme.onSecondary
                  : colorScheme.onSecondaryContainer,
              elevation: 0,
              minimumSize: const Size(0, 40),
              tapTargetSize: MaterialTapTargetSize.padded,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              animationDuration: context.motionDuration(midDuration),
            ).copyWith(
              shape: WidgetStateProperty.resolveWith((states) {
                return RoundedSuperellipseBorder(
                  borderRadius: _resolveBorderRadius(
                    index,
                    isSelected: isSelected,
                    isPressed: states.contains(WidgetState.pressed),
                  ),
                );
              }),
            ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            if (item.icon != null)
              Icon(item.icon, size: 20, fill: isSelected ? 1 : 0),
            Flexible(
              child: Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
    return expand ? Expanded(child: button) : button;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      spacing: 2,
      children: [
        for (var index = 0; index < items.length; index++)
          _buildSegment(context, index),
      ],
    );
  }
}
