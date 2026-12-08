import '../console.dart';

/// The operations task 14 supports.
const Set<String> calculatorOperations = <String>{'+', '-', '*'};

/// Task 14: a calculator over two numbers, or null for an unknown operator.
double? calculate(double left, double right, String? operator) =>
    switch (operator) {
      '+' => left + right,
      '-' => left - right,
      '*' => left * right,
      _ => null,
    };

/// Runs task 14 on a console and returns the line it printed.
String runCalculator(Console console) {
  console.write('Enter the first number: ');
  final double? left = double.tryParse(console.readLine()?.trim() ?? '');
  console.write('Enter the second number: ');
  final double? right = double.tryParse(console.readLine()?.trim() ?? '');
  console.write('Choose an operation (+, -, *): ');
  final String? operator = console.readLine()?.trim();

  final String line;
  if (left == null || right == null) {
    line = 'Invalid numbers entered.';
  } else {
    final double? result = calculate(left, right, operator);
    line = result == null
        ? 'Invalid input: operation not supported.'
        : 'Result: ${_formatNumber(result)}';
  }
  console.writeln(line);
  return line;
}

/// Drops the trailing ".0" so 7 prints as 7 and 7.5 as 7.5.
String _formatNumber(double value) => value == value.roundToDouble()
    ? value.toInt().toString()
    : value.toString();
