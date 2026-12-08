import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  group('Task 14, the calculator', () {
    test('adds, subtracts and multiplies', () {
      expect(calculate(6, 3, '+'), 9);
      expect(calculate(6, 3, '-'), 3);
      expect(calculate(6, 3, '*'), 18);
      expect(calculate(2.5, 2, '+'), 4.5);
    });

    test('returns null for an operator it does not know', () {
      expect(calculate(6, 3, '/'), isNull);
      expect(calculate(6, 3, null), isNull);
      expect(calculate(6, 3, 'plus'), isNull);
    });

    test('reads the two numbers and the operator', () {
      final ScriptedConsole console = ScriptedConsole(<String>['6', '3', '*']);
      expect(runCalculator(console), 'Result: 18');

      final ScriptedConsole decimals = ScriptedConsole(<String>[
        '2.5',
        '2',
        '+',
      ]);
      expect(runCalculator(decimals), 'Result: 4.5');
    });

    test('reports numbers it cannot read', () {
      final ScriptedConsole console = ScriptedConsole(<String>[
        'six',
        '3',
        '+',
      ]);
      expect(runCalculator(console), 'Invalid numbers entered.');
    });

    test('reports an unsupported operation', () {
      final ScriptedConsole console = ScriptedConsole(<String>['6', '3', '/']);
      expect(runCalculator(console), 'Invalid input: operation not supported.');
    });
  });
}
