/// Task 1: introduce a person with string interpolation.
final class Profile {
  Profile({
    required this.name,
    required this.age,
    required this.heightCm,
    required this.country,
  }) {
    if (name.trim().isEmpty) {
      throw ArgumentError.value(name, 'name', 'must not be blank');
    }
    if (age < 1 || age > 130) {
      throw ArgumentError.value(age, 'age', 'must be between 1 and 130');
    }
    if (heightCm < 30 || heightCm > 300) {
      throw ArgumentError.value(
        heightCm,
        'heightCm',
        'must be between 30 and 300',
      );
    }
    if (country.trim().isEmpty) {
      throw ArgumentError.value(country, 'country', 'must not be blank');
    }
  }

  final String name;
  final int age;
  final int heightCm;
  final String country;

  /// The profile sentence the assignment asks for.
  String describe() =>
      'Hello, my name is $name, and I am $age years old, '
      'my height is $heightCm cm, and I am from $country.';
}
