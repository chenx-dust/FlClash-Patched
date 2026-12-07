import 'dart:math';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

const _actionButtonSize = 48.0;
const _headerIconSize = 20.0;
const _actionClearance = 28.0;

class DashboardActionCard extends StatelessWidget {
  const DashboardActionCard({
    super.key,
    required this.leading,
    required this.title,
    required this.actionIcon,
    required this.actionTooltip,
    required this.onActionPressed,
    this.onPressed,
    this.onLongPress,
    this.expandChild = false,
    required this.child,
  });

  final Widget leading;
  final String title;
  final IconData actionIcon;
  final String actionTooltip;
  final VoidCallback? onActionPressed;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final bool expandChild;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final titleColor = context.colorScheme.onSurfaceVariant;
    final titleStyle = context.textTheme.titleSmall?.copyWith(
      color: titleColor,
    );
    final headerContentHeight = max(
      _headerIconSize,
      globalState.measure.titleSmallHeight,
    );
    final headerHeight = headerContentHeight + baseInfoEdgeInsets.top;
    final buttonTop = max(
      0.0,
      baseInfoEdgeInsets.top + headerContentHeight / 2 - _actionButtonSize / 2,
    );
    final buttonEnd = max(0.0, baseInfoEdgeInsets.right - 16.0);
    return CommonCard(
      radius: AppCorner.lg,
      onPressed: onPressed,
      onLongPress: onLongPress,
      child: Stack(
        children: [
          Column(
            mainAxisAlignment: expandChild
                ? MainAxisAlignment.start
                : MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: headerHeight,
                padding: baseInfoEdgeInsets.copyWith(bottom: 0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    leading,
                    const SizedBox(width: 8),
                    Flexible(
                      flex: 1,
                      child: TooltipText(
                        text: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: titleStyle,
                        ),
                      ),
                    ),
                    const SizedBox(width: _actionClearance),
                  ],
                ),
              ),
              if (expandChild) Expanded(child: child) else child,
            ],
          ),
          PositionedDirectional(
            top: buttonTop,
            end: buttonEnd,
            child: IconButton(
              tooltip: actionTooltip,
              style: IconButton.styleFrom(
                foregroundColor: titleColor,
                tapTargetSize: MaterialTapTargetSize.padded,
                visualDensity: VisualDensity.standard,
              ),
              onPressed: onActionPressed,
              icon: Icon(actionIcon, size: 16.ap),
            ),
          ),
        ],
      ),
    );
  }
}
