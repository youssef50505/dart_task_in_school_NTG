# Dart Tasks, Lesson 2 (NTG)

Fifteen introductory Dart exercises from the NTG Flutter track, organised as a small
package with a real entry point, a strict analysis setup and a test for every exercise.

[![CI](https://github.com/youssef50505/dart_task_in_school_NTG/actions/workflows/ci.yml/badge.svg)](https://github.com/youssef50505/dart_task_in_school_NTG/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
![Dart](https://img.shields.io/badge/Dart-3.14-blue)

## The assignment

One program that works through fifteen basic Dart exercises and prints a labelled
section for each one. Each exercise is now its own library under `lib/src/tasks/`, with
the rule as a plain function so it can be tested without a terminal.

| # | Exercise | Library | Dart it practises |
|---|----------|---------|-------------------|
| 1 | Print a short profile sentence | `task01_profile.dart` | `String` / `int`, interpolation, validation |
| 2 | Add two numbers | `task02_arithmetic.dart` | arithmetic, interpolation |
| 3 | Big or small | `task03_big_or_small.dart` | `if` / `else` with a parameterised threshold |
| 4 | Fallback for a null value | `task04_null_fallback.dart` | nullable types, `??` |
| 5 | Sum a list | `task05_list_sum.dart` | `List<int>`, indexed `for` |
| 6 | Celsius to Fahrenheit | `task06_temperature.dart` | `double`, `toStringAsFixed` |
| 7 | Divisible by 3 and by 5 | `task07_divisibility.dart` | `%`, `else if` chain |
| 8 | Names longer than 4 letters | `task08_long_names.dart` | `for-in`, `where`, `String.length` |
| 9 | Items that cost more than 50 | `task09_expensive_items.dart` | `Map<String, int>`, `forEach` |
| 10 | Even or odd from user input | `task10_even_or_odd.dart` | `readLineSync`, `int.tryParse` |
| 11 | Highest and lowest in a list | `task11_min_max.dart` | running min/max, records |
| 12 | Prime check from user input | `task12_primes.dart` | loop with a flag, `break` |
| 13 | Average of the positive numbers | `task13_positive_average.dart` | filtering a mixed `List<num>` |
| 14 | Small calculator from user input | `task14_calculator.dart` | `double.tryParse`, `switch` on the operator |
| 15 | Login check against a map of users | `task15_login.dart` | `Map.containsKey`, empty-input validation |

## Requirements

- Dart SDK 3.14 or newer (`dart --version`)

## Run it

```bash
git clone https://github.com/youssef50505/dart_task_in_school_NTG.git
cd dart_task_in_school_NTG
dart pub get
```

Run all fifteen exercises. Four of them (10, 12, 14, 15) wait for the keyboard, so run
this in a terminal rather than the editor's output window:

```bash
dart run bin/tasks.dart
```

Run only the eleven that need no input, which is also what continuous integration does:

```bash
$ dart run bin/tasks.dart --demo
====== Task 1 ======
Hello, my name is Youssef Hassan, and I am 20 years old, my height is 180 cm, and I am from Egypt.

====== Task 2 ======
The sum of 15 and 25 is 40.

====== Task 3 ======
Big

====== Task 4 ======
This is a default message because the string is null.

====== Task 5 ======
The total sum is 150.
...
====== Task 11 ======
Highest value: 90
Lowest value: 2
```

With input piped in, the interactive exercises answer from it:

```bash
$ printf '7\n13\n6\n3\n*\nadmin\n12345\n' | dart run bin/tasks.dart
...
====== Task 10 ======
Enter a number to check even/odd: The number is Odd

====== Task 12 ======
Enter a number to check if it is prime: 13 is a prime number.

====== Task 14 ======
Enter the first number: Enter the second number: Choose an operation (+, -, *): Result: 18

====== Task 15 ======
Enter username: Enter password: Login successful. Welcome admin!
```

`--version` and `--help` are there as well:

```bash
$ dart run bin/tasks.dart --version
ntg_tasks 1.0.0
```

## Configuration

Nothing that can change between machines is compiled in. The program reads these
variables from the environment; `.env.example` lists them with their defaults.

| Variable | Default | Meaning |
|---|---|---|
| `NTG_STUDENT_NAME` | `Youssef Hassan` | The person task 1 introduces |
| `NTG_STUDENT_AGE` | `20` | Whole number, 1 to 130 |
| `NTG_STUDENT_HEIGHT_CM` | `180` | Whole number, 30 to 300 |
| `NTG_STUDENT_COUNTRY` | `Egypt` | Country in the profile sentence |
| `NTG_INTERACTIVE` | `true` | `false` runs only the exercises that need no input |

A value that cannot be used stops the program with a message naming the variable:

```bash
$ NTG_STUDENT_AGE=old dart run bin/tasks.dart
Configuration error: NTG_STUDENT_AGE must be a whole number, but was old
```

## Tests, analysis and formatting

```bash
dart test     # 66 tests
dart analyze  # No issues found!
dart format --output=none --set-exit-if-changed lib bin test
```

The tests never touch the terminal: the four interactive exercises take a `Console`, so
a test hands them a `ScriptedConsole` with the answers to type and reads back what the
program printed. `test/runner_test.dart` runs the whole program the same way.

`analysis_options.yaml` turns on the `lints` recommended set plus `strict-casts`,
`strict-inference`, `strict-raw-types` and a longer list of individual rules
(`avoid_dynamic_calls`, `prefer_final_locals`, `prefer_single_quotes`,
`require_trailing_commas` and the rest). The analysis is clean.

## Layout

```
bin/tasks.dart            entry point: --demo, --version, --help
lib/ntg_tasks.dart        the public library, one export per exercise
lib/src/console.dart      Console, SystemConsole, ScriptedConsole
lib/src/profile_config.dart  the environment, read and validated once
lib/src/runner.dart       runs the fifteen exercises in order
lib/src/tasks/            one file per exercise
test/                     one test file per exercise, plus the console, the
                          configuration and the runner
example/lesson2_original.dart  the original single-file submission, kept as it was
```

`example/lesson2_original.dart` is the first version of the assignment: all fifteen
exercises in one `main`. It is kept for reference and is excluded from the strict
analysis, because it is the submission rather than part of the package. The same
exercises live in `lib/` with the rules pulled out and tested.

## Continuous integration

`.github/workflows/ci.yml` runs on every push and pull request with the official
`actions/checkout` and `dart-lang/setup-dart` actions: `dart pub get`, the formatting
check, `dart analyze`, `dart test` and `dart run bin/tasks.dart --demo`.

## Known limits

- The data is hard coded, as the assignment asked: the profile, the lists, the items and
  the users are constants in the code or in the environment, not a file or a database.
- The calculator does what the assignment listed: `+`, `-` and `*`. Division is reported
  as an unsupported operation.
- Task 15 compares passwords as plain text against a map in the code. It is a lesson in
  `containsKey`, not a login system.

## Author

Youssef Hassan

## License

MIT. See [LICENSE](LICENSE).
