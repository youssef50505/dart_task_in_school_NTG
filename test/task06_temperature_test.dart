import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  group('Task 6, Celsius to Fahrenheit', () {
    test('converts the assignment temperature', () {
      expect(celsiusToFahrenheit(30), 86);
      expect(describeTemperature(30), '30.0 C is equal to 86.00 F.');
    });

    test('knows the two fixed points of water', () {
      expect(celsiusToFahrenheit(0), 32);
      expect(celsiusToFahrenheit(100), 212);
    });

    test('keeps two decimals in the sentence', () {
      expect(describeTemperature(37), '37.0 C is equal to 98.60 F.');
    });
  });
}
