/// Exercise 2 – Collections & Operators
/// Goal: Work with List, Set, Map and operators.

void exercise2() {
  // List of integers
  List<int> numbers = [1, 2, 3, 4, 5];
  print('Initial List: $numbers');

  // Arithmetic & Comparison operators
  int sum = numbers[0] + numbers[1]; // 1 + 2 = 3
  bool isGreater = numbers[4] > numbers[0]; // 5 > 1 = true
  print('Sum of first two: $sum');
  print('Is last element greater than first? $isGreater');

  // Set (unique values)
  Set<String> uniqueColors = {'Red', 'Green', 'Blue', 'Red'};
  print('Unique Colors Set (note "Red" is not duplicated): $uniqueColors');
  uniqueColors.add('Yellow');
  uniqueColors.remove('Blue');
  print('Colors after add/remove: $uniqueColors');

  // Map (key-value)
  Map<String, dynamic> person = {
    'name': 'Viet',
    'age': 22,
    'city': 'Hanoi',
  };
  print('Initial Map: $person');
  person['job'] = 'Developer'; // Adding key-value
  print('Map after adding job: $person');
  print('Accessing map: Name is ${person['name']}');
}
