import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  group('Task 11, highest and lowest', () {
    test('finds both ends of the assignment list', () {
      final ({int highest, int lowest}) result = minMax(<int>[
        12,
        45,
        2,
        78,
        34,
        90,
        5,
      ]);
      expect(result.highest, 90);
      expect(result.lowest, 2);
    });

    test('works for one number', () {
      final ({int highest, int lowest}) result = minMax(<int>[42]);
      expect(result.highest, 42);
      expect(result.lowest, 42);
    });

    test('works for negative numbers', () {
      final ({int highest, int lowest}) result = minMax(<int>[-5, -1, -9]);
      expect(result.highest, -1);
      expect(result.lowest, -9);
    });

    test('refuses an empty list', () {
      expect(() => minMax(<int>[]), throwsArgumentError);
    });
  });
}
