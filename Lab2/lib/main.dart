/// Lab 2 – Dart Essentials Practice Lab
/// Entry point that orchestrates the execution of exercises.

import 'exercise1.dart';
import 'exercise2.dart';
import 'exercise3.dart';
import 'exercise4.dart';
import 'exercise5.dart';

void main() async {
  print('--- Exercise 1: Basic Syntax & Data Types ---');
  exercise1();

  print('\n--- Exercise 2: Collections & Operators ---');
  exercise2();

  print('\n--- Exercise 3: Control Flow & Functions ---');
  exercise3();

  print('\n--- Exercise 4: Intro to OOP ---');
  exercise4();

  print('\n--- Exercise 5: Async, Future, Null Safety & Streams ---');
  await exercise5();
}
