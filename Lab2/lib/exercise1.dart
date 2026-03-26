/// Exercise 1 – Basic Syntax & Data Types
/// Goal: Practice program structure and variable declarations.

void exercise1() {
  // Integers
  int age = 20;
  // Doubles
  double height = 1.75;
  // Strings
  String name = 'Dart Learner';
  // Booleans
  bool isStudent = true;

  // Print values using string interpolation
  print('Name: $name');
  print('Age: $age');
  print('Height: ${height}m');
  print('Is Student: $isStudent');

  // Expression interpolation
  print('Next year age: ${age + 1}');
}
