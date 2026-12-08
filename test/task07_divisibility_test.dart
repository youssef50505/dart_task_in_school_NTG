import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  group('Task 7, divisibility by 3 and by 5', () {
    test('reports both', () {
      expect(describeDivisibility(15), '15 is divisible by both 3 and 5.');
    });

    test('reports one of them', () {
      expect(describeDivisibility(9), '9 is divisible by 3.');
      expect(describeDivisibility(10), '10 is divisible by 5.');
    });

    test('reports neither', () {
      expect(describeDivisibility(7), '7 is not divisible by 3 or 5.');
    });

    test('treats zero as divisible by both', () {
      expect(describeDivisibility(0), '0 is divisible by both 3 and 5.');
    });
  });
}
