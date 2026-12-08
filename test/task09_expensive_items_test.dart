import 'package:ntg_tasks/ntg_tasks.dart';
import 'package:test/test.dart';

void main() {
  group('Task 9, items above a price', () {
    const Map<String, int> items = <String, int>{
      'Book': 40,
      'Pen': 10,
      'Bag': 150,
      'Shoes': 200,
      'Notebook': 30,
    };

    test('keeps only what costs more than 50', () {
      expect(itemsAbove(items), <String, int>{'Bag': 150, 'Shoes': 200});
    });

    test('keeps the original order of the map', () {
      expect(itemsAbove(items).keys.toList(), <String>['Bag', 'Shoes']);
    });

    test('takes a different price when asked', () {
      expect(itemsAbove(items, price: 39), <String, int>{
        'Book': 40,
        'Bag': 150,
        'Shoes': 200,
      });
    });

    test('returns an empty map when nothing matches', () {
      expect(itemsAbove(items, price: 1000), isEmpty);
      expect(itemsAbove(<String, int>{}), isEmpty);
    });
  });
}
