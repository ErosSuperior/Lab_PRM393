/// Exercise 3 – Control Flow & Functions
/// Goal: Apply if/else, switch, loops, and functions.

void exercise3() {
  // if-else
  int score = 85;
  if (score >= 90) {
    print('Grade: A');
  } else if (score >= 80) {
    print('Grade: B');
  } else {
    print('Grade: C');
  }

  // switch-case
  String day = 'Monday';
  switch (day) {
    case 'Monday':
      print('Today is Monday, start of the week.');
      break;
    case 'Friday':
      print('TGIF!');
      break;
    default:
      print('Mid-week day.');
  }

  // Loops
  List<String> fruits = ['Apple', 'Banana', 'Cherry'];
  
  print('Using for-in loop:');
  for (var fruit in fruits) {
    print('- $fruit');
  }

  print('Using for-each loop:');
  fruits.forEach((f) => print('* $f'));

  // Functions
  print('Addition result (normal function): ${add(10, 5)}');
  print('Multiplication result (arrow function): ${multiply(4, 3)}');
}

// Normal function syntax
int add(int a, int b) {
  return a + b;
}

// Arrow syntax function
int multiply(int a, int b) => a * b;
