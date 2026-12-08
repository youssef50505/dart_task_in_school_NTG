import 'dart:io';

/// The input and output a task needs, so a task can be tested without a terminal.
abstract interface class Console {
  /// Reads one line, or returns null at the end of the input.
  String? readLine();

  /// Writes [text] without a line break.
  void write(String text);

  /// Writes [text] followed by a line break.
  void writeln([String text = '']);
}

/// The real terminal: standard input and standard output.
final class SystemConsole implements Console {
  SystemConsole({Stdin? input, IOSink? output})
    : _input = input ?? stdin,
      _output = output ?? stdout;

  final Stdin _input;
  final IOSink _output;

  @override
  String? readLine() => _input.readLineSync();

  @override
  void write(String text) => _output.write(text);

  @override
  void writeln([String text = '']) => _output.writeln(text);
}

/// A console that answers from a fixed list of lines and keeps everything printed.
final class ScriptedConsole implements Console {
  ScriptedConsole([List<String> answers = const <String>[]])
    : _answers = List<String>.of(answers);

  final List<String> _answers;
  final StringBuffer _output = StringBuffer();
  int _position = 0;

  /// Everything written so far.
  String get output => _output.toString();

  /// The lines that were printed, one entry per [writeln].
  List<String> get lines =>
      _output.toString().split('\n')
        ..removeWhere((String line) => line.isEmpty);

  @override
  String? readLine() {
    if (_position >= _answers.length) {
      return null;
    }
    final String answer = _answers[_position];
    _position += 1;
    return answer;
  }

  @override
  void write(String text) => _output.write(text);

  @override
  void writeln([String text = '']) => _output.writeln(text);
}
