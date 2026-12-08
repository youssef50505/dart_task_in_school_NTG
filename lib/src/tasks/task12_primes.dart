import '../console.dart';

/// Task 12: is this a prime number?
bool isPrime(int value) {
  if (value <= 1) {
    return false;
  }
  for (int divisor = 2; divisor <= value ~/ 2; divisor++) {
    if (value % divisor == 0) {
      return false;
    }
  }
  return true;
}

/// Runs task 12 on a console and returns the line it printed.
String runPrimeCheck(Console console) {
  console.write('Enter a number to check if it is prime: ');
  final int? value = int.tryParse(console.readLine()?.trim() ?? '');
  final String line;
  if (value == null) {
    line = 'Invalid input.';
  } else if (isPrime(value)) {
    line = '$value is a prime number.';
  } else {
    line = '$value is not a prime number.';
  }
  console.writeln(line);
  return line;
}
