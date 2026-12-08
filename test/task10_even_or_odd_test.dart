import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  group('Task 10, even or odd', () {
    test('classifies the number', () {
      expect(evenOrOdd(4), 'Even');
      expect(evenOrOdd(7), 'Odd');
      expect(evenOrOdd(0), 'Even');
      expect(evenOrOdd(-3), 'Odd');
    });

    test('reads a whole number and ignores spaces', () {
      expect(parseWholeNumber(' 42 '), 42);
      expect(parseWholeNumber('-7'), -7);
      expect(parseWholeNumber('4.5'), isNull);
      expect(parseWholeNumber('abc'), isNull);
      expect(parseWholeNumber(null), isNull);
    });

    test('asks for a number and prints the answer', () {
      final ScriptedConsole console = ScriptedConsole(<String>['7']);
      expect(runEvenOrOdd(console), 'The number is Odd');
      expect(
        console.output,
        'Enter a number to check even/odd: The number is Odd\n',
      );
    });

    test('reports bad input', () {
      final ScriptedConsole console = ScriptedConsole(<String>['seven']);
      expect(runEvenOrOdd(console), 'Invalid input.');
    });

    test('reports bad input when the input ends', () {
      final ScriptedConsole console = ScriptedConsole();
      expect(runEvenOrOdd(console), 'Invalid input.');
    });
  });
}
