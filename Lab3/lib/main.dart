/// Lab 3 – Advanced Dart Practice Exercises
/// Entry point that orchestrates the execution of advanced exercises.

import 'exercise1.dart';
import 'exercise2.dart';
import 'exercise3.dart';
import 'exercise4.dart';
import 'exercise5.dart';

void main() async {
  print('=========================================');
  print('      LAB 3 - ADVANCED DART PRACTICE     ');
  print('=========================================\n');

  print('--- Executing Exercise 1 ---');
  await exercise1();

  print('\n--- Executing Exercise 2 ---');
  await exercise2();

  print('\n--- Executing Exercise 3 ---');
  exercise3();

  print('\n--- Executing Exercise 4 ---');
  exercise4();

  print('\n--- Executing Exercise 5 ---');
  exercise5();

  // Give some time for Exercise 4 stream events to finish before program exits
  await Future.delayed(Duration(seconds: 1));
  print('\nAll Lab 3 exercises have been initiated.');
}
