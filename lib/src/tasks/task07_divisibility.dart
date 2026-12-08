/// Task 7: describe how a number divides by 3 and by 5.
String describeDivisibility(int value) {
  final bool byThree = value % 3 == 0;
  final bool byFive = value % 5 == 0;
  if (byThree && byFive) {
    return '$value is divisible by both 3 and 5.';
  }
  if (byThree) {
    return '$value is divisible by 3.';
  }
  if (byFive) {
    return '$value is divisible by 5.';
  }
  return '$value is not divisible by 3 or 5.';
}
