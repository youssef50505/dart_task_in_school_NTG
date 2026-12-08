import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  group('Task 12, prime numbers', () {
    test('accepts primes', () {
      expect(isPrime(2), isTrue);
      expect(isPrime(3), isTrue);
      expect(isPrime(13), isTrue);
      expect(isPrime(97), isTrue);
    });

    test('rejects composites and everything below two', () {
      expect(isPrime(1), isFalse);
      expect(isPrime(0), isFalse);
      expect(isPrime(-7), isFalse);
      expect(isPrime(4), isFalse);
      expect(isPrime(100), isFalse);
      expect(isPrime(91), isFalse);
    });

    test('reads a number and prints the answer', () {
      final ScriptedConsole console = ScriptedConsole(<String>['13']);
      expect(runPrimeCheck(console), '13 is a prime number.');

      final ScriptedConsole composite = ScriptedConsole(<String>['12']);
      expect(runPrimeCheck(composite), '12 is not a prime number.');
    });

    test('reports bad input', () {
      final ScriptedConsole console = ScriptedConsole(<String>['thirteen']);
      expect(runPrimeCheck(console), 'Invalid input.');
    });
  });
}
