import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  final Profile profile = Profile(
    name: 'Youssef Hassan',
    age: 20,
    heightCm: 180,
    country: 'Egypt',
  );

  group('runAllTasks', () {
    test('prints a section for every exercise', () {
      final ScriptedConsole console = ScriptedConsole();
      runAllTasks(console, profile: profile, interactive: false);

      final List<String> headings = console.lines
          .where((String line) => line.startsWith('====== Task '))
          .toList();
      expect(headings.length, 15);
      expect(headings.first, '====== Task 1 ======');
      expect(headings.last, '====== Task 15 ======');
      expect(
        console.lines.where((String line) => line.startsWith('Skipped:')),
        hasLength(4),
        reason: 'four exercises wait for the keyboard',
      );
    });

    test('answers the four interactive exercises from the console', () {
      final ScriptedConsole console = ScriptedConsole(<String>[
        '7',
        '13',
        '6',
        '3',
        '*',
        'admin',
        '12345',
      ]);
      runAllTasks(console, profile: profile);

      expect(console.output, contains('The number is Odd'));
      expect(console.output, contains('13 is a prime number.'));
      expect(console.output, contains('Result: 18'));
      expect(console.output, contains('Login successful. Welcome admin!'));
      expect(console.output, isNot(contains('Skipped:')));
    });

    test('prints the expected answers for the fixed exercises', () {
      final ScriptedConsole console = ScriptedConsole();
      runAllTasks(console, profile: profile, interactive: false);

      expect(console.lines, contains('The sum of 15 and 25 is 40.'));
      expect(console.lines, contains('Big'));
      expect(console.lines, contains('The total sum is 150.'));
      expect(console.lines, contains('30.0 C is equal to 86.00 F.'));
      expect(console.lines, contains('15 is divisible by both 3 and 5.'));
      expect(console.lines, contains('Highest value: 90'));
      expect(console.lines, contains('Lowest value: 2'));
      expect(console.lines, contains('Item: Shoes, Price: 200'));
      expect(
        console.lines,
        contains('Average of positive numbers: 11.833333333333334'),
      );
    });
  });
}
