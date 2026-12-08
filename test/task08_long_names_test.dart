import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  group('Task 8, names longer than four letters', () {
    const List<String> names = <String>[
      'Ali',
      'Ahmed',
      'Sara',
      'Youssef',
      'Maha',
      'Mahmoud',
    ];

    test('keeps the long names in order', () {
      expect(namesLongerThan(names), <String>['Ahmed', 'Youssef', 'Mahmoud']);
    });

    test('takes a different length when asked', () {
      expect(namesLongerThan(names, length: 6), <String>['Youssef', 'Mahmoud']);
      expect(namesLongerThan(names, length: 0), names);
    });

    test('returns an empty list when nothing matches', () {
      expect(namesLongerThan(<String>['Al', 'Bo']), isEmpty);
    });
  });
}
