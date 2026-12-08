import '../console.dart';

/// Task 15: check a username and a password against the known users.
enum LoginStatus { missingInput, rejected, accepted }

/// What happened when the login was checked.
final class LoginResult {
  const LoginResult(this.status, [this.username]);

  final LoginStatus status;
  final String? username;

  /// The sentence the program prints.
  String get message => switch (status) {
    LoginStatus.missingInput => 'Error: username or password cannot be empty.',
    LoginStatus.rejected => 'Invalid username or password.',
    LoginStatus.accepted => 'Login successful. Welcome $username!',
  };
}

/// Checks a login. Empty input is reported separately from a wrong password.
LoginResult checkLogin(
  Map<String, String> users, {
  required String? username,
  required String? password,
}) {
  final String name = username?.trim() ?? '';
  final String secret = password?.trim() ?? '';
  if (name.isEmpty || secret.isEmpty) {
    return const LoginResult(LoginStatus.missingInput);
  }
  if (users[name] == secret) {
    return LoginResult(LoginStatus.accepted, name);
  }
  return const LoginResult(LoginStatus.rejected);
}

/// Runs task 15 on a console and returns the line it printed.
String runLogin(Console console, Map<String, String> users) {
  console.write('Enter username: ');
  final String? username = console.readLine();
  console.write('Enter password: ');
  final String? password = console.readLine();
  final String line = checkLogin(
    users,
    username: username,
    password: password,
  ).message;
  console.writeln(line);
  return line;
}
