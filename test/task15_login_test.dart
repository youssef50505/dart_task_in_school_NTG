import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  const Map<String, String> users = <String, String>{
    'admin': '12345',
    'user': 'password',
    'youssef': '123',
  };

  group('Task 15, the login check', () {
    test('accepts a known user with the right password', () {
      final LoginResult result = checkLogin(
        users,
        username: 'admin',
        password: '12345',
      );
      expect(result.status, LoginStatus.accepted);
      expect(result.message, 'Login successful. Welcome admin!');
    });

    test('rejects a wrong password or an unknown user', () {
      expect(
        checkLogin(users, username: 'admin', password: 'wrong').status,
        LoginStatus.rejected,
      );
      expect(
        checkLogin(users, username: 'nobody', password: '12345').status,
        LoginStatus.rejected,
      );
    });

    test('reports empty input separately', () {
      expect(
        checkLogin(users, username: ' ', password: '12345').status,
        LoginStatus.missingInput,
      );
      expect(
        checkLogin(users, username: 'admin', password: null).status,
        LoginStatus.missingInput,
      );
      expect(
        checkLogin(users, username: null, password: null).message,
        'Error: username or password cannot be empty.',
      );
    });

    test('ignores spaces around the username', () {
      expect(
        checkLogin(users, username: ' admin ', password: '12345').status,
        LoginStatus.accepted,
      );
    });

    test('asks for both fields on a console', () {
      final ScriptedConsole console = ScriptedConsole(<String>[
        'youssef',
        '123',
      ]);
      expect(runLogin(console, users), 'Login successful. Welcome youssef!');
    });
  });
}
