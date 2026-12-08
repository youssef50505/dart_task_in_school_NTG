/// Task 5: add up a list of whole numbers.
int sumAll(List<int> values) {
  int total = 0;
  for (int index = 0; index < values.length; index++) {
    total += values[index];
  }
  return total;
}
