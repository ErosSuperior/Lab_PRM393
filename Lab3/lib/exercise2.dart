import 'dart:convert';

/// Exercise 2 – User Repository with JSON
/// Goal: Practice JSON serialization / deserialization.

class User {
  final String name;
  final String email;

  User({required this.name, required this.email});

  // Factory constructor for JSON deserialization
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'] as String,
      email: json['email'] as String,
    );
  }

  @override
  String toString() => 'User(name: $name, email: $email)';
}

class UserRepository {
  // Simulate fetching JSON data from an API
  Future<List<User>> fetchUsers() async {
    // Simulated JSON response
    const String jsonResponse = '''
    [
      {"name": "Alice", "email": "alice@example.com"},
      {"name": "Bob", "email": "bob@example.com"},
      {"name": "Charlie", "email": "charlie@example.com"}
    ]
    ''';

    await Future.delayed(Duration(milliseconds: 800)); // Simulate network latency

    // Parse JSON
    final List<dynamic> decodedList = json.decode(jsonResponse);
    return decodedList.map((json) => User.fromJson(json)).toList();
  }
}

Future<void> exercise2() async {
  final repository = UserRepository();
  print('Fetching users from simulated API...');

  try {
    List<User> users = await repository.fetchUsers();
    print('Parsed Users:');
    for (var user in users) {
      print('- $user');
    }
  } catch (e) {
    print('Error fetching users: $e');
  }
}
