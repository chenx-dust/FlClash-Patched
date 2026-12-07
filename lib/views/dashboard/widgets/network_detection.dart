import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/providers/app.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NetworkDetection extends ConsumerWidget {
  const NetworkDetection({super.key});

  String _countryCodeToEmoji(String countryCode) {
    final String code = countryCode.toUpperCase();
    if (code.length != 2) {
      return countryCode;
    }
    final int firstLetter = code.codeUnitAt(0) - 0x41 + 0x1F1E6;
    final int secondLetter = code.codeUnitAt(1) - 0x41 + 0x1F1E6;
    return String.fromCharCode(firstLetter) + String.fromCharCode(secondLetter);
  }

  String _getIpText(String ip, bool isIpVisible) {
    if (isIpVisible) {
      return ip;
    }
    if (ip.contains('.')) {
      final parts = ip.split('.');
      if (parts.length == 4) {
        return '${parts[0]}.***.***.***';
      }
    } else if (ip.contains(':')) {
      final parts = ip.split(':');
      if (parts.length >= 2) {
        return '${parts[0]}:${parts[1]}:****:****:****:****:****:****';
      }
    }
    return '***.***.***.***';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = context.appLocalizations;
    final networkDetection = ref.watch(networkDetectionProvider);
    final ipInfo = networkDetection.ipInfo;
    final isLoading = networkDetection.isLoading;
    final emojiTextStyle = context.textTheme.titleMedium?.toLight.copyWith(
      fontFamily: FontFamily.twEmoji.value,
      height: 1,
    );
    final titleTextStyle = context.colorScheme.onSurfaceVariant;
    final descTextStyle = context.textTheme.titleSmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    return SizedBox(
      height: getWidgetHeight(1),
      child: CommonCard(
        radius: AppCorner.lg,
        onPressed: isLoading != true
            ? () => ref.read(checkIpNumProvider.notifier).add()
            : null,
        onLongPress: () => copyText(context, ipInfo?.ip),
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: globalState.measure.titleMediumHeight + 12,
                  padding: baseInfoEdgeInsets.copyWith(bottom: 0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      ipInfo != null
                          ? SizedBox(
                              width: 20,
                              child: Text(
                                _countryCodeToEmoji(ipInfo.countryCode),
                                style: emojiTextStyle,
                              ),
                            )
                          : Icon(Symbols.network_check, color: titleTextStyle),
                      const SizedBox(width: 8),
                      Flexible(
                        flex: 1,
                        child: TooltipText(
                          text: Text(
                            appLocalizations.networkDetection,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: descTextStyle,
                          ),
                        ),
                      ),
                      const SizedBox(width: 28),
                    ],
                  ),
                ),
                Container(
                  padding: baseInfoEdgeInsets.copyWith(top: 0),
                  child: SizedBox(
                    height: globalState.measure.bodyMediumHeight + 2,
                    child: FadeThroughBox(
                      child: ipInfo != null
                          ? TooltipText(
                              text: Text(
                                _getIpText(
                                  ipInfo.ip,
                                  networkDetection.isIpVisible,
                                ),
                                style: context.textTheme.bodyMedium?.toLight
                                    .adjustSize(1),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            )
                          : isLoading == false && ipInfo == null
                          ? Text(
                              appLocalizations.timeout,
                              style: context.textTheme.bodyMedium
                                  ?.copyWith(color: Colors.red)
                                  .adjustSize(1),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            )
                          : Container(
                              padding: const EdgeInsets.all(2),
                              child: const AspectRatio(
                                aspectRatio: 1,
                                child: CommonCircleLoading(),
                              ),
                            ),
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              top: 0,
              right: 0,
              child: IconButton(
                tooltip: networkDetection.isIpVisible
                    ? appLocalizations.hide
                    : appLocalizations.show,
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                style: IconButton.styleFrom(
                  tapTargetSize: MaterialTapTargetSize.padded,
                ),
                onPressed: ipInfo != null
                    ? ref
                          .read(networkDetectionProvider.notifier)
                          .toggleIpVisibility
                    : null,
                icon: Icon(
                  networkDetection.isIpVisible
                      ? Symbols.visibility
                      : Symbols.visibility_off,
                  size: 16.ap,
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
