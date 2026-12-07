import 'dart:math';

import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

double getListHeaderHeight(ProxiesListHeaderStyle style) {
  final measure = globalState.measure;
  return switch (style) {
    ProxiesListHeaderStyle.loose =>
      20 + measure.titleMediumHeight + 4 + measure.bodyMediumHeight + 2,
    ProxiesListHeaderStyle.standard =>
      18 + measure.titleSmallHeight + 3 + measure.labelSmallHeight + 3,
    ProxiesListHeaderStyle.tight => 24 + measure.titleSmallHeight,
  };
}

double getItemHeight(ProxyCardType proxyCardType) {
  final measure = globalState.measure;
  final baseHeight =
      16 + measure.bodyMediumHeight * 2 + measure.bodySmallHeight + 8 + 4;
  return switch (proxyCardType) {
    ProxyCardType.standard => baseHeight + measure.labelSmallHeight + 6,
    ProxyCardType.shrink => baseHeight,
    ProxyCardType.min => baseHeight - measure.bodyMediumHeight,
  };
}

class GroupOffsets {
  const GroupOffsets(this.groups, this.offsets, {this.totalExtent = 0});

  static const empty = GroupOffsets(<Group>[], <double>[]);

  final List<Group> groups;
  final List<double> offsets;
  final double totalExtent;

  bool get isEmpty => offsets.isEmpty;

  double offsetOf(String groupName) {
    final index = groups.indexWhere((group) => group.name == groupName);
    if (index < 0 || index >= offsets.length) {
      return 0;
    }
    return offsets[index];
  }

  Group? groupOf(String groupName) => groups.getGroup(groupName);

  Group? groupAtOffset(double offset) {
    final count = min(groups.length, offsets.length);
    if (count == 0) {
      return null;
    }
    if (offset < offsets[0]) {
      return groups[0];
    }
    var low = 0;
    var high = count - 1;
    while (low < high) {
      final mid = (low + high + 1) >> 1;
      if (offsets[mid] <= offset) {
        low = mid;
      } else {
        high = mid - 1;
      }
    }
    return groups[low];
  }

  Group? groupAtFraction(double fraction) {
    final clamped = fraction.clamp(0.0, 1.0);
    if (totalExtent > 0) {
      return groupAtOffset(clamped * totalExtent);
    }
    if (offsets.isEmpty) {
      return null;
    }
    return groupAtOffset(clamped * offsets.last);
  }
}

double getScrollToSelectedOffset({
  required WidgetRef ref,
  required String groupName,
  required List<Proxy> proxies,
  required int columns,
}) {
  final proxyCardType = ref.read(
    proxiesStyleSettingProvider.select((state) => state.cardType),
  );
  final selectedProxyName = ref.read(selectedProxyNameProvider(groupName));
  final findSelectedIndex = proxies.indexWhere(
    (proxy) => proxy.name == selectedProxyName,
  );
  final selectedIndex = findSelectedIndex != -1 ? findSelectedIndex : 0;
  final rows = (selectedIndex / columns).floor();
  return rows * getItemHeight(proxyCardType) + (rows - 1) * 8;
}
