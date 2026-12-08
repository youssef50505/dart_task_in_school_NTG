import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  group('ProfileConfig', () {
    test('falls back to the assignment values', () {
      final ProfileConfig config = ProfileConfig.from(<String, String>{});
      expect(config.profile.name, 'Youssef Hassan');
      expect(config.profile.age, 20);
      expect(config.profile.heightCm, 180);
      expect(config.profile.country, 'Egypt');
      expect(config.interactive, isTrue);
    });

    test('reads every value from the environment', () {
      final ProfileConfig config = ProfileConfig.from(<String, String>{
        ProfileConfig.envName: '  Mona  ',
        ProfileConfig.envAge: '31',
        ProfileConfig.envHeight: '165',
        ProfileConfig.envCountry: 'Sudan',
        ProfileConfig.envInteractive: 'false',
      });
      expect(config.profile.name, 'Mona');
      expect(config.profile.age, 31);
      expect(config.profile.heightCm, 165);
      expect(config.profile.country, 'Sudan');
      expect(config.interactive, isFalse);
    });

    test('rejects an age that is not a number or is out of range', () {
      expect(
        () => ProfileConfig.from(<String, String>{ProfileConfig.envAge: 'old'}),
        throwsArgumentError,
      );
      expect(
        () => ProfileConfig.from(<String, String>{ProfileConfig.envAge: '0'}),
        throwsArgumentError,
      );
      expect(
        () => ProfileConfig.from(<String, String>{
          ProfileConfig.envHeight: '500',
        }),
        throwsArgumentError,
      );
    });

    test('rejects a flag it cannot read', () {
      expect(
        () => ProfileConfig.from(<String, String>{
          ProfileConfig.envInteractive: 'maybe',
        }),
        throwsArgumentError,
      );
    });

    test('ignores blank values', () {
      final ProfileConfig config = ProfileConfig.from(<String, String>{
        ProfileConfig.envName: '   ',
        ProfileConfig.envAge: '',
      });
      expect(config.profile.name, 'Youssef Hassan');
      expect(config.profile.age, 20);
    });
  });
}
