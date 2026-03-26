import 'dart:convert';
import 'http' as http;
import 'storage_service.dart';

class AuthService {
  static const String baseUrl = 'https://dummyjson.com/auth';
  final StorageService _storageService = StorageService();

  Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        await _storageService.saveToken(data['accessToken']);
        await _storageService.saveUserData(jsonEncode(data));
        return {'success': true, 'userData': data};
      } else {
        return {'success': false, 'message': data['message'] ?? 'Login failed'};
      }
    } catch (e) {
      return {'success': false, 'message': 'An error occurred: $e'};
    }
  }

  Future<void> logout() async {
    await _storageService.clearSession();
  }
}
