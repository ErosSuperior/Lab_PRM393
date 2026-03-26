class Student {
  final int id;
  final String name;
  final int age;
  final String grade;

  Student({
    required this.id,
    required this.name,
    required this.age,
    required this.grade,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'] as int,
      name: json['name'] as String,
      age: json['age'] as int,
      grade: json['grade'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'grade': grade,
    };
  }

  Student copyWith({
    String? name,
    int? age,
    String? grade,
  }) {
    return Student(
      id: id,
      name: name ?? this.name,
      age: age ?? this.age,
      grade: grade ?? this.grade,
    );
  }
}
