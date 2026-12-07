import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/common.dart';
import 'package:fl_clash/models/core.dart';
import 'package:fl_clash/providers/action.dart';
import 'package:fl_clash/providers/app.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'provider_editor.dart';

class ProvidersView extends ConsumerStatefulWidget {
  const ProvidersView({super.key});

  @override
  ConsumerState<ProvidersView> createState() => _ProvidersViewState();
}

class _ProvidersViewState extends ConsumerState<ProvidersView> {
  Future<void> _updateProviders() async {
    final appLocalizations = context.appLocalizations;
    final providers = ref.read(providersProvider);
    final proxiesAction = ref.read(proxiesActionProvider.notifier);
    final List<UpdatingMessage> messages = [];
    final updateProviders = providers.map<Future>((provider) async {
      try {
        final message = await proxiesAction.updateProvider(
          provider,
          showLoading: true,
        );
        if (message.isNotEmpty) {
          messages.add(UpdatingMessage(label: provider.name, message: message));
        }
      } catch (error) {
        messages.add(
          UpdatingMessage(
            label: provider.name,
            message: userFacingErrorMessage(error, appLocalizations),
          ),
        );
      }
    });
    await Future.wait(updateProviders);
    proxiesAction.updateGroupsDebounce();
    if (messages.isNotEmpty) {
      unawaited(dialogs.showAllUpdatingMessagesDialog(messages));
    }
  }

  List<Widget> _buildSection({
    required String title,
    required List<ExternalProvider> providers,
  }) {
    if (providers.isEmpty) {
      return const [];
    }
    return [
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        sliver: SliverToBoxAdapter(child: ListHeader(title: title)),
      ),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        sliver: SliverList.builder(
          itemCount: providers.length,
          itemBuilder: (_, index) {
            final provider = providers[index];
            final position = ItemPosition.get(index, providers.length);
            return ItemPositionProvider(
              position: position,
              child: ProviderItem(
                key: ValueKey(provider.name),
                provider: provider,
              ),
            );
          },
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    final bottomPadding =
        SheetProvider.of(context)?.type == SheetType.bottomSheet
        ? 0.0
        : MediaQuery.paddingOf(context).bottom;
    final providers = ref.watch(providersProvider);
    final proxyProviders = providers
        .where((item) => item.type == 'Proxy')
        .toList();
    final ruleProviders = providers
        .where((item) => item.type == 'Rule')
        .toList();
    return AdaptiveSheetScaffold(
      actions: [
        IconButtonData(
          icon: Symbols.sync,
          onPressed: _updateProviders,
          tooltip: appLocalizations.update,
        ),
      ],
      body: CustomScrollView(
        slivers: [
          ..._buildSection(
            title: appLocalizations.proxies,
            providers: proxyProviders,
          ),
          ..._buildSection(
            title: appLocalizations.rules,
            providers: ruleProviders,
          ),
          SliverToBoxAdapter(child: SizedBox(height: 16 + bottomPadding)),
        ],
      ),
      title: appLocalizations.providers,
    );
  }
}

class ProviderItem extends ConsumerWidget {
  final ExternalProvider provider;

  const ProviderItem({super.key, required this.provider});

  Future<void> _handleUpdateProvider(WidgetRef ref) async {
    if (provider.vehicleType != 'HTTP') return;
    final proxiesAction = ref.read(proxiesActionProvider.notifier);
    await globalState.safeRun(() async {
      final message = await proxiesAction.updateProvider(
        provider,
        showLoading: true,
      );
      if (message.isNotEmpty) throw MessageException(message);
    }, silence: false);
    proxiesAction.updateGroupsDebounce();
  }

  Future<void> _handleSideLoadProvider(WidgetRef ref) async {
    if (!provider.canEditAsText) return;
    final proxiesAction = ref.read(proxiesActionProvider.notifier);
    await globalState.safeRun<void>(() async {
      final platformFile = await picker.pickerFile();
      if (platformFile == null || provider.path == null) return;
      final bytes = await platformFile.readBytes();
      await File(provider.path!).safeWriteAsBytes(bytes);
      final message = await proxiesAction.sideLoadExternalProvider(
        provider,
        utf8.decode(bytes),
        showLoading: true,
      );
      if (message.isNotEmpty) throw MessageException(message);
    });
    proxiesAction.updateGroupsDebounce();
  }

  void _handlePreview(BuildContext context) {
    if (provider.path == null || !provider.canEditAsText) {
      return;
    }
    BaseNavigator.push<String>(context, ProviderEditorView(provider: provider));
  }

  void _handleEdit(BuildContext context) {
    if (provider.path == null || !provider.canEditAsText) {
      return;
    }
    BaseNavigator.push<String>(
      context,
      ProviderEditorView(provider: provider, editable: true),
    );
  }

  Future<void> _handleExportFile(BuildContext context) async {
    final path = provider.path;
    if (path == null) {
      return;
    }
    final result = await globalState.safeRun<bool>(() async {
      final uri = await picker.saveFile(
        provider.name,
        await File(path).readAsBytes(),
      );
      return uri != null;
    }, title: context.appLocalizations.tip);
    if (result == true && context.mounted) {
      context.showSnackBar(context.appLocalizations.exportSuccess);
    }
  }

  void _handleShowSubscriptionInfo() {
    unawaited(
      dialogs.showCommonDialog<void>(
        child: Builder(
          builder: (context) {
            return CommonDialog(
              backgroundColor: context.colorScheme.surfaceContainerLow,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              title: context.appLocalizations.subscriptionInfo,
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(context.appLocalizations.close),
                ),
              ],
              child: SubscriptionInfoDetailView(
                subscriptionInfo: provider.subscriptionInfo!,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget? _buildProviderMetadata(BuildContext context) {
    final countLabel = switch (provider.type) {
      'Proxy' => context.appLocalizations.proxiesCount(provider.count),
      'Rule' => context.appLocalizations.rulesCount(provider.count),
      _ => null,
    };
    final chips = [
      if (provider.updateAt.microsecondsSinceEpoch > 0)
        MetaChip(label: provider.updateAt.getLastUpdateTimeDesc(context)),
      if (provider.count > 0 && countLabel != null) MetaChip(label: countLabel),
    ];
    final subscriptionInfo = provider.subscriptionInfo;
    final hasSubscriptionInfo =
        subscriptionInfo != null && subscriptionInfo.total > 0;
    if (chips.isEmpty && !hasSubscriptionInfo) {
      return null;
    }
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          if (hasSubscriptionInfo)
            SubscriptionInfoView(subscriptionInfo: subscriptionInfo),
          if (chips.isNotEmpty)
            Wrap(spacing: 4, runSpacing: 4, children: chips),
        ],
      ),
    );
  }

  List<CommonPopupMenuItem> _menuItems(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final subscriptionInfo = provider.subscriptionInfo;
    return [
      if (provider.canEditAsText && provider.path != null)
        CommonPopupMenuItem(
          icon: Symbols.visibility,
          label: appLocalizations.preview,
          onPressed: () {
            _handlePreview(context);
          },
        ),
      if (provider.canEditAsText && provider.path != null)
        CommonPopupMenuItem(
          icon: Symbols.edit,
          label: appLocalizations.edit,
          onPressed: () {
            _handleEdit(context);
          },
        ),
      if (provider.canEditAsText)
        CommonPopupMenuItem(
          icon: Symbols.upload,
          label: appLocalizations.upload,
          onPressed: () {
            _handleSideLoadProvider(ref);
          },
        ),
      if (provider.path != null)
        CommonPopupMenuItem(
          icon: Symbols.file_copy,
          label: appLocalizations.exportFile,
          onPressed: () {
            _handleExportFile(context);
          },
        ),
      if (provider.vehicleType == 'HTTP')
        CommonPopupMenuItem(
          icon: Symbols.sync,
          label: appLocalizations.sync,
          onPressed: () {
            _handleUpdateProvider(ref);
          },
        ),
      if (subscriptionInfo != null && subscriptionInfo.total > 0)
        CommonPopupMenuItem(
          icon: Symbols.data_usage,
          label: appLocalizations.subscriptionInfo,
          onPressed: _handleShowSubscriptionInfo,
        ),
    ];
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isUpdating = ref.watch(isUpdatingProvider(provider.updatingKey));
    return DecorationListItem(
      minVerticalPadding: 8,
      contentPadding: const EdgeInsets.only(left: 16, right: 0),
      title: Text(provider.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: _buildProviderMetadata(context),
      trailing: SizedBox.square(
        dimension: kMinInteractiveDimension,
        child: FadeThroughBox(
          alignment: Alignment.center,
          child: isUpdating
              ? const SizedBox.square(
                  key: ValueKey('loading'),
                  dimension: kMinInteractiveDimension,
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: CommonCircleLoading(),
                  ),
                )
              : CommonPopupBox(
                  key: const ValueKey('menu'),
                  popupBuilder: (_) =>
                      CommonPopupMenu(items: _menuItems(context, ref)),
                  targetBuilder: (open) {
                    return IconButton(
                      tooltip: context.appLocalizations.more,
                      onPressed: () {
                        open();
                      },
                      icon: const Icon(Symbols.more_vert),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
