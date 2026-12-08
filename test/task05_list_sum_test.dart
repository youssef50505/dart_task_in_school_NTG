import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  group('Task 5, summing a list', () {
    test('adds the assignment list', () {
      expect(sumAll(<int>[10, 20, 30, 40, 50]), 150);
    });

    test('returns zero for an empty list', () {
      expect(sumAll(<int>[]), 0);
    });

    test('adds negative numbers', () {
      expect(sumAll(<int>[5, -5, -2]), -2);
    });
  });
}
