/// Task 11: the highest and the lowest value in a list.
({int highest, int lowest}) minMax(List<int> values) {
  if (values.isEmpty) {
    throw ArgumentError.value(values, 'values', 'needs at least one number');
  }
  int highest = values.first;
  int lowest = values.first;
  for (final int value in values) {
    if (value > highest) {
      highest = value;
    }
    if (value < lowest) {
      lowest = value;
    }
  }
  return (highest: highest, lowest: lowest);
}
