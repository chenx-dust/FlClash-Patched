import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/views/proxies/common.dart';
import 'package:flutter_test/flutter_test.dart';

Group _group(String name) => Group(type: GroupType.Selector, name: name);

void main() {
  test('an offset is looked up in the very list it was measured from', () {
    const offsets = GroupOffsets([], []);

    expect(offsets.isEmpty, isTrue);
    expect(offsets.offsetOf('anything'), 0);
  });

  test('a filtered list resolves its own indexes', () {
    final offsets = GroupOffsets([_group('b'), _group('d')], const [0, 120]);

    expect(offsets.offsetOf('b'), 0);
    expect(offsets.offsetOf('d'), 120);
    expect(offsets.groupOf('d')?.name, 'd');
  });

  test('a group the measured list does not carry falls back to the top', () {
    final offsets = GroupOffsets([_group('b')], const [0]);

    expect(offsets.offsetOf('a'), 0);
    expect(offsets.groupOf('a'), isNull);
  });

  group('groupAtOffset', () {
    test('returns null when empty', () {
      expect(GroupOffsets.empty.groupAtOffset(0), isNull);
      expect(GroupOffsets.empty.groupAtOffset(100), isNull);
    });

    test('clamps offsets before the first group to the first group', () {
      final offsets = GroupOffsets([_group('a'), _group('b')], const [0, 200]);

      expect(offsets.groupAtOffset(-50)?.name, 'a');
      expect(offsets.groupAtOffset(0)?.name, 'a');
    });

    test('resolves exact boundaries, mid-ranges, and offsets past the end', () {
      final offsets = GroupOffsets(
        [_group('a'), _group('b'), _group('c')],
        const [0, 200, 350],
        totalExtent: 500,
      );

      expect(offsets.groupAtOffset(199.9)?.name, 'a');
      expect(offsets.groupAtOffset(200)?.name, 'b');
      expect(offsets.groupAtOffset(275)?.name, 'b');
      expect(offsets.groupAtOffset(349.9)?.name, 'b');
      expect(offsets.groupAtOffset(350)?.name, 'c');
      expect(offsets.groupAtOffset(999)?.name, 'c');
    });
  });

  group('groupAtFraction', () {
    test('returns null when empty', () {
      expect(GroupOffsets.empty.groupAtFraction(0.5), isNull);
    });

    test('maps non-uniform group heights across totalExtent', () {
      final offsets = GroupOffsets(
        [_group('big'), _group('collapsed-1'), _group('collapsed-2')],
        const [0, 800, 900],
        totalExtent: 1000,
      );

      expect(offsets.groupAtFraction(-0.2)?.name, 'big');
      expect(offsets.groupAtFraction(0.0)?.name, 'big');
      expect(offsets.groupAtFraction(0.79)?.name, 'big');
      expect(offsets.groupAtFraction(0.80)?.name, 'collapsed-1');
      expect(offsets.groupAtFraction(0.85)?.name, 'collapsed-1');
      expect(offsets.groupAtFraction(0.90)?.name, 'collapsed-2');
      expect(offsets.groupAtFraction(1.0)?.name, 'collapsed-2');
      expect(offsets.groupAtFraction(1.5)?.name, 'collapsed-2');
    });

    test('falls back to offsets.last when totalExtent is omitted', () {
      final offsets = GroupOffsets(
        [_group('a'), _group('b'), _group('c')],
        const [0, 200, 400],
      );

      expect(offsets.groupAtFraction(0.0)?.name, 'a');
      expect(offsets.groupAtFraction(0.5)?.name, 'b');
      expect(offsets.groupAtFraction(1.0)?.name, 'c');
    });
  });
}
