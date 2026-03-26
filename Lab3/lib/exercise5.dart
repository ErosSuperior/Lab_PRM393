/// Exercise 5 – Factory Constructors & Cache
/// Goal: Show how factory constructors implement caching and singletons.

class Settings {
  // Private static instance for caching
  static Settings? _cache;
  
  // Private constructor to prevent direct instantiation
  Settings._internal();

  // Factory constructor that returns a singleton instance
  factory Settings() {
    print('Checking cache...');
    if (_cache == null) {
      print('Creating new Settings instance...');
      _cache = Settings._internal();
    } else {
      print('Returning cached Settings instance...');
    }
    return _cache!;
  }

  void showMessage() {
    print('Welcome to App Settings (Singleton).');
  }
}

void exercise5() {
  print('--- Exercise 5 Start ---');

  // Get instances using factory constructor
  print('Instantiating Settings a...');
  Settings a = Settings();
  
  print('Instantiating Settings b...');
  Settings b = Settings();

  // Verify that both variables refer to the same object
  bool isIdentical = identical(a, b);
  print('Are both instances identical? $isIdentical');
  
  if (isIdentical) {
    print('SUCCESS: Singleton pattern confirmed via factory constructor.');
  }

  a.showMessage();
}
