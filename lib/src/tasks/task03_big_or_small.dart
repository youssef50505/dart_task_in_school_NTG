/// Task 3: say whether a number is big or small.
String classifySize(int value, {int threshold = 100}) =>
    value > threshold ? 'Big' : 'Small';
