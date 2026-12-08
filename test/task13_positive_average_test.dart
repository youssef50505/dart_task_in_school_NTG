import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  group('Task 13, average of the positive numbers', () {
    test('ignores the negatives', () {
      final double? average = averageOfPositives(<num>[
        10,
        -5,
        20.5,
        -10.2,
        5,
        -2,
      ]);
      expect(average, closeTo(35.5 / 3, 1e-9));
    });

    test('returns null when there is no positive number', () {
      expect(averageOfPositives(<num>[-1, -2.5]), isNull);
      expect(averageOfPositives(<num>[]), isNull);
      expect(averageOfPositives(<num>[0]), isNull);
    });

    test('handles a single positive number', () {
      expect(averageOfPositives(<num>[7]), 7);
    });
  });
}
