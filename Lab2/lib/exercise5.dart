import 'dart:async';

/// Exercise 5 – Async, Future, Null Safety & Streams
/// Goal: Work with Dart’s asynchronous features and null safety.

Future<void> exercise5() async {
  // async/await with Future
  print('Loading data...');
  String result = await fetchData();
  print('Result: $result');

  // Null safety operators
  String? name; // Nullable
  print('Nullable name: $name');
  
  // ?? operator (if-null)
  String displayName = name ?? 'Guest';
  print('Display Name (using ??): $displayName');

  // ! operator (assertion - use with caution)
  name = 'Viet';
  print('Forced name (!): ${name!}');

  // Streams
  print('Starting Stream:');
  Stream<int> countStream = simpleCountStream(3);
  await for (int val in countStream) {
    print('Stream Value: $val');
  }
  print('Stream Finished.');
}

// Simulate loading using Future.delayed
Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 1));
  return 'Data loaded successfully!';
}

// Simple Stream
Stream<int> simpleCountStream(int max) async* {
  for (int i = 1; i <= max; i++) {
    await Future.delayed(Duration(milliseconds: 500));
    yield i;
  }
}
