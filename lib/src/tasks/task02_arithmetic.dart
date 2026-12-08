/// Task 2: add two whole numbers.
int add(int left, int right) => left + right;

/// The sentence printed for task 2.
String sumSentence(int left, int right) =>
    'The sum of $left and $right is ${add(left, right)}.';
