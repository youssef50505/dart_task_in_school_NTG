import '../console.dart';

/// Task 10: even or odd.
String evenOrOdd(int value) => value % 2 == 0 ? 'Even' : 'Odd';

/// Reads a whole number typed by the user, or null when the text is not one.
int? parseWholeNumber(String? input) => int.tryParse(input?.trim() ?? '');

/// Runs task 10 on a console and returns the line it printed for the number.
String runEvenOrOdd(Console console) {
  console.write('Enter a number to check even/odd: ');
  final int? value = parseWholeNumber(console.readLine());
  if (value == null) {
    console.writeln('Invalid input.');
    return 'Invalid input.';
  }
  final String result = 'The number is ${evenOrOdd(value)}';
  console.writeln(result);
  return result;
}
