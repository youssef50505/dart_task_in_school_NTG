/// Task 6: convert Celsius to Fahrenheit.
double celsiusToFahrenheit(double celsius) => (celsius * 9 / 5) + 32;

/// The sentence printed for task 6, with the temperature to two decimals.
String describeTemperature(double celsius) {
  final double fahrenheit = celsiusToFahrenheit(celsius);
  return '${celsius.toStringAsFixed(1)} C is equal to '
      '${fahrenheit.toStringAsFixed(2)} F.';
}
