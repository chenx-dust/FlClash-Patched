import 'dart:math';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/app.dart';
import 'package:fl_clash/providers/config.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_color_utilities/hct/hct.dart';

class ThemeModeItem {
  final ThemeMode themeMode;
  final IconData iconData;
  final String label;

  const ThemeModeItem({
    required this.themeMode,
    required this.iconData,
    required this.label,
  });
}

class FontFamilyItem {
  final FontFamily fontFamily;
  final String label;

  const FontFamilyItem({required this.fontFamily, required this.label});
}

class ThemeView extends StatelessWidget {
  const ThemeView({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    return CommonScaffold(
      title: appLocalizations.theme,
      body: CustomScrollView(
        slivers: [
          const _ThemeModeItem(),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          const _PrimaryColorItem(),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          _ThemeSettingsSection(showTvMode: !system.isTV),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
        ],
      ),
    );
  }
}

class ItemCard extends StatelessWidget {
  final Widget child;
  final String title;
  final List<Widget> actions;

  const ItemCard({
    super.key,
    required this.title,
    required this.child,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ListHeader(title: title, actions: actions),
        child,
      ],
    );
  }
}

class _ThemeModeItem extends ConsumerWidget {
  const _ThemeModeItem();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final themeMode = ref.watch(
      themeSettingProvider.select((state) => state.themeMode),
    );
    final List<ThemeModeItem> themeModeItems = [
      ThemeModeItem(
        iconData: Symbols.auto_mode,
        label: appLocalizations.auto,
        themeMode: ThemeMode.system,
      ),
      ThemeModeItem(
        iconData: Symbols.light_mode,
        label: appLocalizations.light,
        themeMode: ThemeMode.light,
      ),
      ThemeModeItem(
        iconData: Symbols.dark_mode,
        label: appLocalizations.dark,
        themeMode: ThemeMode.dark,
      ),
    ];
    return SliverToBoxAdapter(
      child: ItemCard(
        title: appLocalizations.themeMode,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ConnectedButtonGroup<ThemeMode>(
            items: [
              for (final item in themeModeItems)
                ConnectedButtonGroupItem<ThemeMode>(
                  value: item.themeMode,
                  icon: item.iconData,
                  label: item.label,
                ),
            ],
            selected: themeMode,
            onSelected: (value) {
              ref
                  .read(themeSettingProvider.notifier)
                  .update((state) => state.copyWith(themeMode: value));
            },
          ),
        ),
      ),
    );
  }
}

class _PrimaryColorItem extends ConsumerStatefulWidget {
  const _PrimaryColorItem();

  @override
  ConsumerState<_PrimaryColorItem> createState() => _PrimaryColorItemState();
}

class _PrimaryColorItemState extends ConsumerState<_PrimaryColorItem> {
  int? _removablePrimaryColor;

  Future<void> _handleReset() async {
    final res = await dialogs.showMessage(
      message: TextSpan(text: context.appLocalizations.resetTip),
    );
    if (res != true) {
      return;
    }
    ref.read(themeSettingProvider.notifier).update((state) {
      return state.copyWith(
        primaryColors: defaultPrimaryColors,
        primaryColor: defaultPrimaryColor,
        schemeVariant: DynamicSchemeVariant.content,
      );
    });
  }

  Future<void> _handleDel() async {
    final appLocalizations = context.appLocalizations;
    if (_removablePrimaryColor == null) {
      return;
    }
    final res = await dialogs.showMessage(
      message: TextSpan(
        text: appLocalizations.deleteTip(appLocalizations.colorSchemes),
      ),
    );
    if (res != true) {
      return;
    }
    ref.read(themeSettingProvider.notifier).update((state) {
      final newPrimaryColors = List<int>.from(state.primaryColors)
        ..remove(_removablePrimaryColor);
      int? newPrimaryColor = state.primaryColor;
      if (state.primaryColor == _removablePrimaryColor) {
        if (newPrimaryColors.contains(defaultPrimaryColor)) {
          newPrimaryColor = defaultPrimaryColor;
        } else {
          newPrimaryColor = null;
        }
      }
      return state.copyWith(
        primaryColors: newPrimaryColors,
        primaryColor: newPrimaryColor,
      );
    });
    setState(() {
      _removablePrimaryColor = null;
    });
  }

  Future<void> _handleAdd() async {
    final appLocalizations = context.appLocalizations;
    final res = await dialogs.showCommonDialog<int>(
      child: const _PaletteDialog(),
    );
    if (res == null) {
      return;
    }
    final isExists = ref.read(
      themeSettingProvider.select((state) => state.primaryColors.contains(res)),
    );
    if (isExists && mounted) {
      context.showNotifier(
        appLocalizations.existsTip(appLocalizations.colorSchemes),
        level: MessageLevel.warning,
      );
      return;
    }
    ref.read(themeSettingProvider.notifier).update((state) {
      return state.copyWith(
        primaryColors: List.from(state.primaryColors)..add(res),
      );
    });
  }

  Future<void> _handleChangeSchemeVariant() async {
    final schemeVariant = ref.read(
      themeSettingProvider.select((state) => state.schemeVariant),
    );
    final value = await dialogs.showCommonDialog<DynamicSchemeVariant>(
      child: OptionsDialog<DynamicSchemeVariant>(
        title: context.appLocalizations.colorSchemes,
        options: DynamicSchemeVariant.values,
        textBuilder: (item) => item.label,
        value: schemeVariant,
      ),
    );
    if (value == null) {
      return;
    }
    ref.read(themeSettingProvider.notifier).update((state) {
      return state.copyWith(schemeVariant: value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    final themeColors = ref.watch(
      themeSettingProvider.select(
        (state) => ThemeColorsSelectorState(
          primaryColor: state.primaryColor,
          primaryColors: state.primaryColors,
          schemeVariant: state.schemeVariant,
          isDefault:
              state.primaryColor == defaultPrimaryColor &&
              intListEquality.equals(
                state.primaryColors,
                defaultPrimaryColors,
              ) &&
              state.schemeVariant == DynamicSchemeVariant.content,
        ),
      ),
    );
    final primaryColor = themeColors.primaryColor;
    final primaryColors = [null, ...themeColors.primaryColors];
    final schemeVariant = themeColors.schemeVariant;
    final isEquals = themeColors.isDefault;

    return SliverToBoxAdapter(
      child: CommonPopScope(
        canPop: _removablePrimaryColor == null,
        onPop: (context) {
          if (_removablePrimaryColor != null) {
            setState(() {
              _removablePrimaryColor = null;
            });
            return false;
          }
          return true;
        },
        child: ItemCard(
          title: appLocalizations.themeColor,
          actions: [
            if (_removablePrimaryColor == null)
              FilledButton(
                onPressed: _handleChangeSchemeVariant,
                child: Text(schemeVariant.label),
              ),
            if (_removablePrimaryColor != null)
              FilledButton(
                onPressed: _clearRemovable,
                child: Text(appLocalizations.cancel),
              ),
            if (_removablePrimaryColor == null && !isEquals)
              IconButton.filledTonal(
                tooltip: context.appLocalizations.reset,
                onPressed: _handleReset,
                icon: const Icon(Symbols.replay),
              ),
          ],
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: _PrimaryColorGrid(
              colors: primaryColors,
              selectedColor: primaryColor,
              removableColor: _removablePrimaryColor,
              onSelect: _handleSelectColor,
              onRequestRemove: _markRemovable,
              onDelete: _handleDel,
              onAdd: _handleAdd,
            ),
          ),
        ),
      ),
    );
  }

  void _clearRemovable() {
    setState(() {
      _removablePrimaryColor = null;
    });
  }

  void _markRemovable(int? color) {
    setState(() {
      _removablePrimaryColor = color;
    });
  }

  void _handleSelectColor(int? color) {
    _clearRemovable();
    ref
        .read(themeSettingProvider.notifier)
        .update((state) => state.copyWith(primaryColor: color));
  }
}

class _PrimaryColorGrid extends StatelessWidget {
  const _PrimaryColorGrid({
    required this.colors,
    required this.selectedColor,
    required this.removableColor,
    required this.onSelect,
    required this.onRequestRemove,
    required this.onDelete,
    required this.onAdd,
  });

  final List<int?> colors;
  final int? selectedColor;
  final int? removableColor;
  final void Function(int? color) onSelect;
  final void Function(int? color) onRequestRemove;
  final VoidCallback onDelete;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final columns = max((constraints.maxWidth / 96).ceil(), 3);
        final itemWidth = (constraints.maxWidth - (columns - 1) * 16) / columns;
        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            for (final color in colors)
              _PrimaryColorTile(
                color: color,
                width: itemWidth,
                isSelected: color == selectedColor,
                isRemovable: removableColor != null && removableColor == color,
                onSelect: () => onSelect(color),
                onRequestRemove: () => onRequestRemove(color),
                onDelete: onDelete,
              ),
            if (removableColor == null)
              _AddPrimaryColorTile(width: itemWidth, onPressed: onAdd),
          ],
        );
      },
    );
  }
}

class _PrimaryColorTile extends StatelessWidget {
  const _PrimaryColorTile({
    required this.color,
    required this.width,
    required this.isSelected,
    required this.isRemovable,
    required this.onSelect,
    required this.onRequestRemove,
    required this.onDelete,
  });

  final int? color;
  final double width;
  final bool isSelected;
  final bool isRemovable;
  final VoidCallback onSelect;
  final VoidCallback onRequestRemove;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.none,
      width: width,
      height: width,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          EffectGestureDetector(
            onLongPress: onRequestRemove,
            child: ColorSchemeBox(
              isSelected: isSelected,
              primaryColor: color != null ? Color(color!) : null,
              onPressed: onSelect,
            ),
          ),
          if (isRemovable)
            Padding(
              padding: const EdgeInsets.all(8),
              child: IconButton.filledTonal(
                tooltip: context.appLocalizations.delete,
                onPressed: onDelete,
                style: IconButton.styleFrom(
                  backgroundColor: context.colorScheme.errorContainer,
                  foregroundColor: context.colorScheme.onErrorContainer,
                ),
                icon: const Icon(Symbols.delete),
              ),
            ),
        ],
      ),
    );
  }
}

class _AddPrimaryColorTile extends StatelessWidget {
  const _AddPrimaryColorTile({required this.width, required this.onPressed});

  final double width;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: width,
      padding: const EdgeInsets.all(4),
      child: IconButton.filledTonal(
        tooltip: context.appLocalizations.add,
        onPressed: onPressed,
        style: IconButton.styleFrom(shape: AppShape.md),
        icon: const Icon(Symbols.add),
      ),
    );
  }
}

class _ThemeSettingsSection extends ConsumerWidget {
  final bool showTvMode;

  const _ThemeSettingsSection({required this.showTvMode});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final supportsPredictiveBack = system.supportsPredictiveBack(
      ref.watch(versionProvider),
    );
    return SliverPadding(
      padding: sectionPagePadding,
      sliver: SliverToBoxAdapter(
        child: generateSectionV3(
          title: context.appLocalizations.options,
          isFirst: true,
          items: [
            const _PrueBlackItem(),
            if (system.isLinux) const _MonochromeTrayIconItem(),
            if (supportsPredictiveBack) const _PredictiveBackItem(),
            if (showTvMode) const _TvModeItem(),
            const _TabAnimationItem(),
            const _SwipeToSwitchPageItem(),
            const _TextScaleFactorItem(),
          ],
        ),
      ),
    );
  }
}

class _PrueBlackItem extends ConsumerWidget {
  const _PrueBlackItem();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final prueBlack = ref.watch(
      themeSettingProvider.select((state) => state.pureBlack),
    );
    return ListItem.toggle(
      leading: const Icon(Symbols.contrast),
      title: Text(appLocalizations.pureBlackMode),
      value: prueBlack,
      onChanged: (value) {
        ref
            .read(themeSettingProvider.notifier)
            .update((state) => state.copyWith(pureBlack: value));
      },
    );
  }
}

class _MonochromeTrayIconItem extends ConsumerWidget {
  const _MonochromeTrayIconItem();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final monochromeTrayIcon = ref.watch(
      themeSettingProvider.select((state) => state.monochromeTrayIcon),
    );
    return ListItem.toggle(
      leading: const Icon(Symbols.filter_b_and_w),
      title: Text(context.appLocalizations.monochromeTrayIcon),
      value: monochromeTrayIcon,
      onChanged: (value) {
        ref
            .read(themeSettingProvider.notifier)
            .update((state) => state.copyWith(monochromeTrayIcon: value));
      },
    );
  }
}

class _PredictiveBackItem extends ConsumerWidget {
  const _PredictiveBackItem();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final predictiveBack = ref.watch(
      themeSettingProvider.select((state) => state.predictiveBack),
    );
    return ListItem.toggle(
      leading: const Icon(Symbols.swipe_right_alt),
      title: Text(context.appLocalizations.predictiveBack),
      value: predictiveBack,
      onChanged: (value) {
        ref
            .read(themeSettingProvider.notifier)
            .update((state) => state.copyWith(predictiveBack: value));
      },
    );
  }
}

class _TvModeItem extends ConsumerWidget {
  const _TvModeItem();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _appSettingToggle(
      ref: ref,
      icon: Symbols.tv,
      title: context.appLocalizations.tvMode,
      select: (state) => state.tvMode,
      update: (state, value) => state.copyWith(tvMode: value),
    );
  }
}

class _TabAnimationItem extends ConsumerWidget {
  const _TabAnimationItem();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _appSettingToggle(
      ref: ref,
      icon: Symbols.animation,
      title: context.appLocalizations.tabAnimation,
      select: (state) => state.isAnimateToPage,
      update: (state, value) => state.copyWith(isAnimateToPage: value),
    );
  }
}

class _SwipeToSwitchPageItem extends ConsumerWidget {
  const _SwipeToSwitchPageItem();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _appSettingToggle(
      ref: ref,
      icon: Symbols.swipe,
      title: context.appLocalizations.swipeToSwitchPage,
      select: (state) => state.isSwipeToPage,
      update: (state, value) => state.copyWith(isSwipeToPage: value),
    );
  }
}

Widget _appSettingToggle({
  required WidgetRef ref,
  required IconData icon,
  required String title,
  required bool Function(AppSettingProps state) select,
  required AppSettingProps Function(AppSettingProps state, bool value) update,
}) {
  final value = ref.watch(appSettingProvider.select(select));
  return ListItem.toggle(
    leading: Icon(icon),
    title: Text(title),
    value: value,
    onChanged: (next) {
      ref
          .read(appSettingProvider.notifier)
          .update((state) => update(state, next));
    },
  );
}

class _TextScaleFactorItem extends ConsumerWidget {
  const _TextScaleFactorItem();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final textScale = ref.watch(
      themeSettingProvider.select((state) => state.textScale),
    );
    final String process = '${(textScale.scale * 100).round()}%';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListItem.toggle(
          leading: const Icon(Symbols.text_fields),
          title: Text(appLocalizations.textScale),
          value: textScale.enable,
          onChanged: (value) {
            ref
                .read(themeSettingProvider.notifier)
                .update((state) => state.copyWith.textScale(enable: value));
          },
        ),
        AnimatedSwitcher(
          duration: context.motionDuration(midDuration),
          switchInCurve: Easing.standardDecelerate,
          switchOutCurve: Easing.standardAccelerate,
          transitionBuilder: (child, animation) {
            return SizeTransition(
              sizeFactor: animation,
              alignment: Alignment.topCenter,
              child: FadeTransition(opacity: animation, child: child),
            );
          },
          child: textScale.enable
              ? Padding(
                  key: const ValueKey(true),
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 16,
                    bottom: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    mainAxisSize: MainAxisSize.max,
                    spacing: 16,
                    children: [
                      Expanded(
                        child: SliderTheme(
                          data: SliderDefaultsM3(context),
                          child: Slider(
                            min: minTextScale,
                            max: maxTextScale,
                            divisions: 6,
                            label: process,
                            value: textScale.scale,
                            onChanged: (value) {
                              ref
                                  .read(themeSettingProvider.notifier)
                                  .update(
                                    (state) =>
                                        state.copyWith.textScale(scale: value),
                                  );
                            },
                          ),
                        ),
                      ),
                      Text(
                        process,
                        style: context.textTheme.labelLarge?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                )
              : const SizedBox(key: ValueKey(false)),
        ),
      ],
    );
  }
}

class _PaletteDialog extends StatefulWidget {
  const _PaletteDialog();

  @override
  State<_PaletteDialog> createState() => _PaletteDialogState();
}

class _PaletteDialogState extends State<_PaletteDialog> {
  final _controller = ValueNotifier<Color>(Color(Hct.from(0, 0, 60).toInt()));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    return CommonDialog(
      title: appLocalizations.palette,
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text(appLocalizations.cancel),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(_controller.value.toARGB32());
          },
          child: Text(appLocalizations.confirm),
        ),
      ],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(width: 300, child: Palette(controller: _controller)),
        ],
      ),
    );
  }
}
