import 'dart:async';

/// Exercise 4 – Stream Transformation
/// Goal: Use functional stream operators.

void exercise4() {
  print('--- Exercise 4 Start ---');

  // 1. Create a stream of numbers 1–5
  Stream<int> numberStream = Stream.fromIterable([1, 2, 3, 4, 5]);

  // 2-3. Transform values: square them and then filter even ones
  Stream<int> transformedStream = numberStream
      .map((n) => n * n) // 1, 4, 9, 16, 25
      .where((n) => n % 2 == 0); // 4, 16

  // 4. Listen and print
  transformedStream.listen(
    (n) => print('Stream Value (Squared & Even Only): $n'),
    onDone: () => print('Stream Transformation Complete.'),
  );
}
