import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  group('Task 2, adding two numbers', () {
    test('adds the assignment numbers', () {
      expect(add(15, 25), 40);
      expect(sumSentence(15, 25), 'The sum of 15 and 25 is 40.');
    });

    test('handles zero and negative numbers', () {
      expect(add(0, 0), 0);
      expect(add(-5, 5), 0);
      expect(add(-3, -4), -7);
    });
  });
}
