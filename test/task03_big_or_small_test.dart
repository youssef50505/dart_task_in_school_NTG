import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  group('Task 3, big or small', () {
    test('calls anything above 100 big', () {
      expect(classifySize(150), 'Big');
      expect(classifySize(101), 'Big');
    });

    test('calls 100 and below small', () {
      expect(classifySize(100), 'Small');
      expect(classifySize(0), 'Small');
      expect(classifySize(-4), 'Small');
    });

    test('takes a different threshold when asked', () {
      expect(classifySize(50, threshold: 10), 'Big');
      expect(classifySize(5, threshold: 10), 'Small');
    });
  });
}
