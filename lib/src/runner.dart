import 'console.dart';
import 'profile_config.dart';
import 'tasks/task01_profile.dart';
import 'tasks/task02_arithmetic.dart';
import 'tasks/task03_big_or_small.dart';
import 'tasks/task04_null_fallback.dart';
import 'tasks/task05_list_sum.dart';
import 'tasks/task06_temperature.dart';
import 'tasks/task07_divisibility.dart';
import 'tasks/task08_long_names.dart';
import 'tasks/task09_expensive_items.dart';
import 'tasks/task10_even_or_odd.dart';
import 'tasks/task11_min_max.dart';
import 'tasks/task12_primes.dart';
import 'tasks/task13_positive_average.dart';
import 'tasks/task14_calculator.dart';
import 'tasks/task15_login.dart';

/// The users task 15 checks against.
const Map<String, String> knownUsers = <String, String>{
  'admin': '12345',
  'user': 'password',
  'youssef': '123',
};

/// Runs the fifteen exercises in order and prints a labelled section for each one.
///
/// With [interactive] false the four exercises that wait for the keyboard are
/// reported as skipped, which is what continuous integration and `--demo` do.
void runAllTasks(
  Console console, {
  required Profile profile,
  bool interactive = true,
}) {
  console.writeln('====== Task 1 ======');
  console.writeln(profile.describe());

  console.writeln();
  console.writeln('====== Task 2 ======');
  console.writeln(sumSentence(15, 25));

  console.writeln();
  console.writeln('====== Task 3 ======');
  console.writeln(classifySize(150));

  console.writeln();
  console.writeln('====== Task 4 ======');
  const String? missing = null;
  console.writeln(withFallback(missing));

  console.writeln();
  console.writeln('====== Task 5 ======');
  const List<int> numbers = <int>[10, 20, 30, 40, 50];
  console.writeln('The total sum is ${sumAll(numbers)}.');

  console.writeln();
  console.writeln('====== Task 6 ======');
  console.writeln(describeTemperature(30));

  console.writeln();
  console.writeln('====== Task 7 ======');
  console.writeln(describeDivisibility(15));

  console.writeln();
  console.writeln('====== Task 8 ======');
  const List<String> names = <String>[
    'Ali',
    'Ahmed',
    'Sara',
    'Youssef',
    'Maha',
    'Mahmoud',
  ];
  for (final String name in namesLongerThan(names)) {
    console.writeln(name);
  }

  console.writeln();
  console.writeln('====== Task 9 ======');
  const Map<String, int> items = <String, int>{
    'Book': 40,
    'Pen': 10,
    'Bag': 150,
    'Shoes': 200,
    'Notebook': 30,
  };
  itemsAbove(items).forEach((String name, int price) {
    console.writeln('Item: $name, Price: $price');
  });

  console.writeln();
  console.writeln('====== Task 10 ======');
  _orSkip(console, interactive, () => runEvenOrOdd(console));

  console.writeln();
  console.writeln('====== Task 11 ======');
  const List<int> task11Numbers = <int>[12, 45, 2, 78, 34, 90, 5];
  final ({int highest, int lowest}) extremes = minMax(task11Numbers);
  console.writeln('Highest value: ${extremes.highest}');
  console.writeln('Lowest value: ${extremes.lowest}');

  console.writeln();
  console.writeln('====== Task 12 ======');
  _orSkip(console, interactive, () => runPrimeCheck(console));

  console.writeln();
  console.writeln('====== Task 13 ======');
  const List<num> mixedNumbers = <num>[10, -5, 20.5, -10.2, 5, -2];
  final double? average = averageOfPositives(mixedNumbers);
  console.writeln(
    average == null
        ? 'No positive numbers found.'
        : 'Average of positive numbers: $average',
  );

  console.writeln();
  console.writeln('====== Task 14 ======');
  _orSkip(console, interactive, () => runCalculator(console));

  console.writeln();
  console.writeln('====== Task 15 ======');
  _orSkip(console, interactive, () => runLogin(console, knownUsers));
}

void _orSkip(Console console, bool interactive, void Function() task) {
  if (!interactive) {
    console.writeln('Skipped: this exercise waits for keyboard input.');
    return;
  }
  task();
}

/// Reads the environment and runs every exercise.
void runFromEnvironment(Console console, {bool? interactiveOverride}) {
  final ProfileConfig config = ProfileConfig.fromEnvironment();
  runAllTasks(
    console,
    profile: config.profile,
    interactive: interactiveOverride ?? config.interactive,
  );
}
