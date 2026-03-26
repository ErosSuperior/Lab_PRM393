import 'dart:async';

/// Exercise 3 – Async + Microtask Debugging
/// Goal: Differentiate microtask and event queues.

void exercise3() {
  print('--- Exercise 3 Start ---');

  // 1. Regular Synchronous print
  print('1. Synchronous Print');

  // 2. Future (Event Queue)
  Future(() {
    print('4. Future (Event Queue) Callback');
  });

  // 3. Microtask (Microtask Queue)
  scheduleMicrotask(() {
    print('3. Microtask Callback');
  });

  // 4. Another Synchronous print
  print('2. Synchronous Print End');

  /*
  EXPLANATION:
  Execution Order:
  1. Synchronous code runs first (prints 1 and 2).
  2. The Microtask Queue is checked before the Event Queue. 
     Therefore, the microtask (3) runs immediately after the current synchronous block.
  3. The Event Queue is checked after the Microtask Queue is empty.
     The Future (4) runs last.
  */
}
