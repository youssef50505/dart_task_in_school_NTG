import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  group('Task 1, the profile sentence', () {
    test('interpolates every field', () {
      final Profile profile = Profile(
        name: 'Youssef Hassan',
        age: 20,
        heightCm: 180,
        country: 'Egypt',
      );
      expect(
        profile.describe(),
        'Hello, my name is Youssef Hassan, and I am 20 years old, '
        'my height is 180 cm, and I am from Egypt.',
      );
    });

    test('refuses a blank name or country', () {
      expect(
        () => Profile(name: '  ', age: 20, heightCm: 180, country: 'Egypt'),
        throwsArgumentError,
      );
      expect(
        () => Profile(name: 'Youssef', age: 20, heightCm: 180, country: ' '),
        throwsArgumentError,
      );
    });

    test('refuses an age or a height outside the supported range', () {
      expect(
        () => Profile(name: 'Youssef', age: 0, heightCm: 180, country: 'Egypt'),
        throwsArgumentError,
      );
      expect(
        () =>
            Profile(name: 'Youssef', age: 131, heightCm: 180, country: 'Egypt'),
        throwsArgumentError,
      );
      expect(
        () => Profile(name: 'Youssef', age: 20, heightCm: 10, country: 'Egypt'),
        throwsArgumentError,
      );
    });
  });
}
