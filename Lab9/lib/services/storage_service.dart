import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import '../models/student_model.dart';

class StorageService {
  final String _fileName = 'students.json';

  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/$_fileName');
  }

  Future<List<Student>> loadStudents() async {
    try {
      final file = await _localFile;

      // 1. Try to read from local storage first (Lab 9.2)
      if (await file.exists()) {
        final contents = await file.readAsString();
        final List<dynamic> jsonList = json.decode(contents);
        return jsonList.map((j) => Student.fromJson(j)).toList();
      }

      // 2. Fallback to Assets if file doesn't exist (Lab 9.1)
      final String assetData = await rootBundle.loadString('assets/data/students.json');
      final List<dynamic> jsonList = json.decode(assetData);
      
      // Save asset data to local storage for future edits
      await saveStudents(jsonList.map((j) => Student.fromJson(j)).toList());
      
      return jsonList.map((j) => Student.fromJson(j)).toList();
    } catch (e) {
      print('Error loading students: $e');
      return [];
    }
  }

  Future<void> saveStudents(List<Student> students) async {
    final file = await _localFile;
    final String jsonString = json.encode(students.map((s) => s.toJson()).toList());
    await file.writeAsString(jsonString);
  }
}
