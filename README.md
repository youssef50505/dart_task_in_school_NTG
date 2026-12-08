# Dart Tasks - Lesson 2 (NTG school assignment)

Fifteen Dart exercises done as a school assignment at NTG (Flutter track). Everything is in one
runnable file: `youssef-hassan-lesson2-tasks.dart`.

## The assignment

Write one program that works through fifteen basic Dart exercises and prints a labelled section for
each one.

| # | Exercise | Dart it practises |
|---|----------|-------------------|
| 1 | Print a short profile sentence | `String` / `int`, string interpolation |
| 2 | Add two numbers | arithmetic, interpolation |
| 3 | Big or small | `if` / `else` |
| 4 | Fallback for a null value | nullable types, `??` |
| 5 | Sum a list | `List<int>`, indexed `for` loop |
| 6 | Celsius to Fahrenheit | `double`, `toStringAsFixed` |
| 7 | Divisible by 3 and by 5 | `%`, `else if` chain |
| 8 | Print the names longer than 4 letters | `for-in`, `String.length` |
| 9 | Print the items that cost more than 50 | `Map<String, int>`, `forEach` |
| 10 | Even or odd from user input | `stdin.readLineSync`, `int.tryParse` |
| 11 | Highest and lowest in a list | loop with running min/max |
| 12 | Prime check from user input | loop with a flag, `break` |
| 13 | Average of the positive numbers | filtering a mixed `List<num>` |
| 14 | Small calculator from user input | `double.tryParse`, `switch` on the operator |
| 15 | Login check against a map of users | `Map.containsKey`, empty-input validation |

## Run it

```bash
dart run youssef-hassan-lesson2-tasks.dart
```

Tasks 10, 12, 14 and 15 wait for keyboard input, so run it in a terminal rather than the IDE's
output window.

## What the assignment taught

- Declaring and printing typed variables, and reading numbers the user types.
- Choosing the right loop: indexed `for`, `for-in`, and a `while` countdown.
- Handling bad input with `tryParse` instead of letting the program crash.
- Splitting one problem into a condition chain (task 7) and into a small algorithm (prime check).

## Notes

- Written in March 2026 while learning Flutter at NTG.
- MIT licensed, © 2026 Youssef Hassan. See `LICENSE`.
