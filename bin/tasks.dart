import 'dart:io';

import 'package:ntg_tasks/ntg_tasks.dart';

const String programVersion = '1.0.0';

void main(List<String> arguments) {
  if (arguments.contains('--help') || arguments.contains('-h')) {
    _printUsage();
    return;
  }
  if (arguments.contains('--version')) {
    stdout.writeln('ntg_tasks $programVersion');
    return;
  }

  final bool demo = arguments.contains('--demo');
  final Console console = SystemConsole();
  try {
    runFromEnvironment(console, interactiveOverride: demo ? false : null);
  } on ArgumentError catch (error) {
    stderr.writeln('Configuration error: ${error.message}');
    exitCode = 2;
  }
}

void _printUsage() {
  stdout.writeln('ntg_tasks $programVersion');
  stdout.writeln(
    'Usage: dart run bin/tasks.dart [--demo] [--version] [--help]',
  );
  stdout.writeln(
    '  (no flag)  run all fifteen exercises, four of them ask for input',
  );
  stdout.writeln('  --demo     run the eleven exercises that need no input');
  stdout.writeln('  --version  print the version');
  stdout.writeln('  --help     print this text');
  stdout.writeln();
  stdout.writeln(
    'Configuration comes from the environment: '
    '${ProfileConfig.envName}, ${ProfileConfig.envAge}, '
    '${ProfileConfig.envHeight}, ${ProfileConfig.envCountry}, '
    '${ProfileConfig.envInteractive}.',
  );
}
