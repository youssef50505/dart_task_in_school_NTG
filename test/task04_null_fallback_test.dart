import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  group('Task 4, the null fallback', () {
    test('prints the default message for a missing value', () {
      expect(withFallback(null), defaultFallbackMessage);
    });

    test('treats an empty or blank value as missing', () {
      expect(withFallback(''), defaultFallbackMessage);
      expect(withFallback('   '), defaultFallbackMessage);
    });

    test('keeps a real value and trims it', () {
      expect(withFallback('  hello  '), 'hello');
    });

    test('takes a different fallback when asked', () {
      expect(withFallback(null, fallback: 'nothing here'), 'nothing here');
    });
  });
}
