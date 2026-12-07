import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/providers/config.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

class ProxiesSetting extends StatelessWidget {
  const ProxiesSetting({super.key});

  IconData _getIconWithProxiesType(ProxiesType type) {
    return switch (type) {
      ProxiesType.tab => Symbols.view_carousel,
      ProxiesType.list => Symbols.view_list,
    };
  }

  IconData _getIconWithProxiesSortType(ProxiesSortType type) {
    return switch (type) {
      ProxiesSortType.none => Symbols.sort,
      ProxiesSortType.delay => Symbols.network_ping,
      ProxiesSortType.name => Symbols.sort_by_alpha,
    };
  }

  String _getStringProxiesSortType(BuildContext context, ProxiesSortType type) {
    final appLocalizations = context.appLocalizations;
    return switch (type) {
      ProxiesSortType.none => appLocalizations.defaultText,
      ProxiesSortType.delay => appLocalizations.delay,
      ProxiesSortType.name => appLocalizations.name,
    };
  }

  String getTextForProxiesLayout(
    BuildContext context,
    ProxiesLayout proxiesLayout,
  ) {
    final appLocalizations = context.appLocalizations;
    return switch (proxiesLayout) {
      ProxiesLayout.tight => appLocalizations.tight,
      ProxiesLayout.standard => appLocalizations.standard,
      ProxiesLayout.loose => appLocalizations.loose,
    };
  }

  String _getTextForProxiesListHeaderStyle(
    BuildContext context,
    ProxiesListHeaderStyle style,
  ) {
    final appLocalizations = context.appLocalizations;
    return switch (style) {
      ProxiesListHeaderStyle.loose => appLocalizations.loose,
      ProxiesListHeaderStyle.standard => appLocalizations.standard,
      ProxiesListHeaderStyle.tight => appLocalizations.tight,
    };
  }

  String _getTextWithProxiesIconStyle(
    BuildContext context,
    ProxiesIconStyle style,
  ) {
    final appLocalizations = context.appLocalizations;
    return switch (style) {
      ProxiesIconStyle.standard => appLocalizations.standard,
      ProxiesIconStyle.none => appLocalizations.none,
      ProxiesIconStyle.icon => appLocalizations.onlyIcon,
    };
  }

  String _getTextWithProxiesIconSource(
    BuildContext context,
    ProxiesIconSource source,
  ) {
    final appLocalizations = context.appLocalizations;
    return switch (source) {
      ProxiesIconSource.standard => appLocalizations.defaultText,
      ProxiesIconSource.config => appLocalizations.onlyConfig,
      ProxiesIconSource.emoji => appLocalizations.onlyEmoji,
    };
  }

  Widget _buildChipSection<T>({
    required String title,
    required List<T> values,
    required T Function(WidgetRef ref) select,
    required void Function(WidgetRef ref, T value) onSelected,
    required String Function(T value) labelBuilder,
    IconData Function(T value)? iconBuilder,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListHeader(title: title),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Consumer(
            builder: (_, ref, _) {
              final selectedValue = select(ref);
              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final item in values)
                    ChoiceChip(
                      avatar: iconBuilder != null
                          ? Icon(iconBuilder(item), size: 18)
                          : null,
                      showCheckmark: iconBuilder == null,
                      label: Text(labelBuilder(item)),
                      selected: selectedValue == item,
                      onSelected: (_) => onSelected(ref, item),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStyleSetting(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListHeader(
          title: appLocalizations.style,
          padding: listHeaderPadding.copyWith(top: 8.ap),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Consumer(
            builder: (_, ref, _) {
              final proxiesType = ref.watch(
                proxiesStyleSettingProvider.select((state) => state.type),
              );
              return ConnectedButtonGroup<ProxiesType>(
                items: [
                  for (final item in ProxiesType.values)
                    ConnectedButtonGroupItem<ProxiesType>(
                      value: item,
                      icon: _getIconWithProxiesType(item),
                      label: item.label,
                    ),
                ],
                selected: proxiesType,
                onSelected: (value) {
                  ref.read(proxiesStyleSettingProvider.notifier).update((
                    state,
                  ) {
                    return state.copyWith(type: value);
                  });
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSortSetting(BuildContext context) {
    return _buildChipSection<ProxiesSortType>(
      title: context.appLocalizations.sort,
      values: ProxiesSortType.values,
      select: (ref) => ref.watch(
        proxiesStyleSettingProvider.select((state) => state.sortType),
      ),
      onSelected: (ref, item) {
        ref.read(proxiesStyleSettingProvider.notifier).update((state) {
          return state.copyWith(sortType: item);
        });
      },
      labelBuilder: (item) => _getStringProxiesSortType(context, item),
      iconBuilder: _getIconWithProxiesSortType,
    );
  }

  Widget _buildSizeSetting(BuildContext context) {
    return _buildChipSection<ProxyCardType>(
      title: context.appLocalizations.size,
      values: ProxyCardType.values,
      select: (ref) => ref.watch(
        proxiesStyleSettingProvider.select((state) => state.cardType),
      ),
      onSelected: (ref, item) {
        ref.read(proxiesStyleSettingProvider.notifier).update((state) {
          return state.copyWith(cardType: item);
        });
      },
      labelBuilder: (item) => item.label,
    );
  }

  Widget _buildLayoutSetting(BuildContext context) {
    return _buildChipSection<ProxiesLayout>(
      title: context.appLocalizations.layout,
      values: ProxiesLayout.values,
      select: (ref) => ref.watch(
        proxiesStyleSettingProvider.select((state) => state.layout),
      ),
      onSelected: (ref, item) {
        ref.read(proxiesStyleSettingProvider.notifier).update((state) {
          return state.copyWith(layout: item);
        });
      },
      labelBuilder: (item) => getTextForProxiesLayout(context, item),
    );
  }

  Widget _buildGroupStyleSetting(BuildContext context) {
    return _buildChipSection<ProxiesIconStyle>(
      title: context.appLocalizations.iconStyle,
      values: ProxiesIconStyle.values,
      select: (ref) => ref.watch(
        proxiesStyleSettingProvider.select((state) => state.iconStyle),
      ),
      onSelected: (ref, item) {
        ref.read(proxiesStyleSettingProvider.notifier).update((state) {
          return state.copyWith(iconStyle: item);
        });
      },
      labelBuilder: (item) => _getTextWithProxiesIconStyle(context, item),
    );
  }

  Widget _buildListHeaderStyleSetting(BuildContext context) {
    return _buildChipSection<ProxiesListHeaderStyle>(
      title: context.appLocalizations.header,
      values: ProxiesListHeaderStyle.values,
      select: (ref) => ref.watch(
        proxiesStyleSettingProvider.select((state) => state.listHeaderStyle),
      ),
      onSelected: (ref, item) {
        ref.read(proxiesStyleSettingProvider.notifier).update((state) {
          return state.copyWith(listHeaderStyle: item);
        });
      },
      labelBuilder: (item) => _getTextForProxiesListHeaderStyle(context, item),
    );
  }

  Widget _buildGroupIconSourceSetting(BuildContext context) {
    return _buildChipSection<ProxiesIconSource>(
      title: context.appLocalizations.iconSource,
      values: ProxiesIconSource.values,
      select: (ref) => ref.watch(
        proxiesStyleSettingProvider.select((state) => state.iconSource),
      ),
      onSelected: (ref, item) {
        ref.read(proxiesStyleSettingProvider.notifier).update((state) {
          return state.copyWith(iconSource: item);
        });
      },
      labelBuilder: (item) => _getTextWithProxiesIconSource(context, item),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: 32 + MediaQuery.viewPaddingOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStyleSetting(context),
          _buildSortSetting(context),
          _buildLayoutSetting(context),
          _buildSizeSetting(context),
          Consumer(
            builder: (_, ref, child) {
              final isList = ref.watch(
                proxiesStyleSettingProvider.select(
                  (state) => state.type == ProxiesType.list,
                ),
              );
              return AnimatedCrossFade(
                duration: context.motionDuration(midDuration),
                alignment: AlignmentDirectional.topStart,
                sizeCurve: Easing.standard,
                firstCurve: Easing.standard,
                secondCurve: Easing.standard,
                crossFadeState: isList
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
                firstChild: const SizedBox(width: double.infinity),
                secondChild: ExcludeSemantics(
                  excluding: !isList,
                  child: ExcludeFocus(
                    excluding: !isList,
                    child: IgnorePointer(ignoring: !isList, child: child!),
                  ),
                ),
              );
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildListHeaderStyleSetting(context),
                _buildGroupStyleSetting(context),
                _buildGroupIconSourceSetting(context),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
