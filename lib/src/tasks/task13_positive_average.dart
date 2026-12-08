/// Task 13: the average of the positive numbers, or null when there are none.
double? averageOfPositives(List<num> values) {
  double total = 0;
  int count = 0;
  for (final num value in values) {
    if (value > 0) {
      total += value;
      count++;
    }
  }
  return count == 0 ? null : total / count;
}
