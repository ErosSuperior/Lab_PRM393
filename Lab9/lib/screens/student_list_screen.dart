import 'package:flutter/material.dart';
import '../models/student_model.dart';
import '../services/storage_service.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  final StorageService _storageService = StorageService();
  List<Student> _allStudents = [];
  List<Student> _filteredStudents = [];
  final TextEditingController _searchController = TextEditingController();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final students = await _storageService.loadStudents();
    setState(() {
      _allStudents = students;
      _filteredStudents = students;
      _isLoading = false;
    });
  }

  void _filterStudents(String query) {
    setState(() {
      _filteredStudents = _allStudents
          .where((s) => s.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  Future<void> _saveAndRefresh() async {
    await _storageService.saveStudents(_allStudents);
    _filterStudents(_searchController.text);
  }

  // CRUD Operations
  void _addStudent(String name, int age, String grade) {
    final newId = _allStudents.isEmpty ? 1 : _allStudents.map((s) => s.id).reduce((a, b) => a > b ? a : b) + 1;
    final newStudent = Student(id: newId, name: name, age: age, grade: grade);
    setState(() {
      _allStudents.add(newStudent);
    });
    _saveAndRefresh();
  }

  void _editStudent(Student student, String name, int age, String grade) {
    setState(() {
      final index = _allStudents.indexWhere((s) => s.id == student.id);
      if (index != -1) {
        _allStudents[index] = student.copyWith(name: name, age: age, grade: grade);
      }
    });
    _saveAndRefresh();
  }

  void _deleteStudent(int id) {
    setState(() {
      _allStudents.removeWhere((s) => s.id == id);
    });
    _saveAndRefresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Management (JSON)'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Search Bar
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      labelText: 'Search by name',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onChanged: _filterStudents,
                  ),
                ),
                // Student List
                Expanded(
                  child: ListView.builder(
                    itemCount: _filteredStudents.length,
                    itemBuilder: (context, index) {
                      final student = _filteredStudents[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        child: ListTile(
                          title: Text(student.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text('Age: ${student.age} | Grade: ${student.grade}'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () => _showStudentDialog(student: student),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _confirmDelete(student.id),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showStudentDialog(),
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _confirmDelete(int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Delete'),
        content: const Text('Are you sure you want to delete this student?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _deleteStudent(id);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Student deleted')));
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showStudentDialog({Student? student}) {
    final nameController = TextEditingController(text: student?.name ?? '');
    final ageController = TextEditingController(text: student?.age.toString() ?? '');
    final gradeController = TextEditingController(text: student?.grade ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(student == null ? 'Add Student' : 'Edit Student'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
            TextField(controller: ageController, decoration: const InputDecoration(labelText: 'Age'), keyboardType: TextInputType.number),
            TextField(controller: gradeController, decoration: const InputDecoration(labelText: 'Grade')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              final name = nameController.text.trim();
              final age = int.tryParse(ageController.text) ?? 0;
              final grade = gradeController.text.trim();

              if (name.isNotEmpty && age > 0 && grade.isNotEmpty) {
                if (student == null) {
                  _addStudent(name, age, grade);
                } else {
                  _editStudent(student, name, age, grade);
                }
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saved changes')));
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
