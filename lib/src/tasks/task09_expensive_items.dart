/// Task 9: keep the items that cost more than [price].
Map<String, int> itemsAbove(Map<String, int> items, {int price = 50}) {
  final Map<String, int> kept = <String, int>{};
  items.forEach((String name, int cost) {
    if (cost > price) {
      kept[name] = cost;
    }
  });
  return kept;
}
