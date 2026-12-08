import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  group('ScriptedConsole', () {
    test('answers in order and then ends', () {
      final ScriptedConsole console = ScriptedConsole(<String>[
        'first',
        'second',
      ]);
      expect(console.readLine(), 'first');
      expect(console.readLine(), 'second');
      expect(console.readLine(), isNull);
    });

    test('keeps everything that was printed', () {
      final ScriptedConsole console = ScriptedConsole();
      console.write('a');
      console.writeln('b');
      console.writeln();
      expect(console.output, 'ab\n\n');
      expect(console.lines, <String>['ab']);
    });

    test('copies the answers it was given', () {
      final List<String> answers = <String>['one'];
      final ScriptedConsole console = ScriptedConsole(answers);
      answers.add('two');
      expect(console.readLine(), 'one');
      expect(console.readLine(), isNull);
    });
  });
}
