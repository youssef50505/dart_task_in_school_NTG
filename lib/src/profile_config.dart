import 'dart:io';

import 'tasks/task01_profile.dart';

/// What the program reads from the environment before it starts.
///
/// Every value has a default, so the program runs as shipped on a machine with
/// an empty environment. See `.env.example`.
final class ProfileConfig {
  const ProfileConfig({required this.profile, required this.interactive});

  final Profile profile;

  /// Whether the tasks that ask for keyboard input should run.
  final bool interactive;

  static const String envName = 'NTG_STUDENT_NAME';
  static const String envAge = 'NTG_STUDENT_AGE';
  static const String envHeight = 'NTG_STUDENT_HEIGHT_CM';
  static const String envCountry = 'NTG_STUDENT_COUNTRY';
  static const String envInteractive = 'NTG_INTERACTIVE';

  static const String defaultName = 'Youssef Hassan';
  static const int defaultAge = 20;
  static const int defaultHeightCm = 180;
  static const String defaultCountry = 'Egypt';

  /// Reads the process environment.
  factory ProfileConfig.fromEnvironment() =>
      ProfileConfig.from(Platform.environment);

  /// Reads a set of values, usually the process environment.
  ///
  /// Throws [ArgumentError] when a value is present but cannot be used.
  factory ProfileConfig.from(Map<String, String> environment) {
    final String name = _text(environment, envName, defaultName);
    final int age = _wholeNumber(environment, envAge, defaultAge, 1, 130);
    final int height = _wholeNumber(
      environment,
      envHeight,
      defaultHeightCm,
      30,
      300,
    );
    final String country = _text(environment, envCountry, defaultCountry);
    final bool interactive = _flag(environment, envInteractive, true);
    return ProfileConfig(
      profile: Profile(
        name: name,
        age: age,
        heightCm: height,
        country: country,
      ),
      interactive: interactive,
    );
  }

  static String _text(
    Map<String, String> environment,
    String key,
    String fallback,
  ) {
    final String? raw = environment[key];
    if (raw == null || raw.trim().isEmpty) {
      return fallback;
    }
    return raw.trim();
  }

  static int _wholeNumber(
    Map<String, String> environment,
    String key,
    int fallback,
    int minimum,
    int maximum,
  ) {
    final String? raw = environment[key];
    if (raw == null || raw.trim().isEmpty) {
      return fallback;
    }
    final int? value = int.tryParse(raw.trim());
    if (value == null) {
      throw ArgumentError('$key must be a whole number, but was $raw');
    }
    if (value < minimum || value > maximum) {
      throw ArgumentError('$key must be between $minimum and $maximum');
    }
    return value;
  }

  static bool _flag(
    Map<String, String> environment,
    String key,
    bool fallback,
  ) {
    final String? raw = environment[key];
    if (raw == null || raw.trim().isEmpty) {
      return fallback;
    }
    return switch (raw.trim().toLowerCase()) {
      'true' || '1' || 'yes' || 'on' => true,
      'false' || '0' || 'no' || 'off' => false,
      _ => throw ArgumentError('$key must be true or false, but was $raw'),
    };
  }
}
