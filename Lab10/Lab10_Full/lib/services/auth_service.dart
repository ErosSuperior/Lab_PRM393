import 'dart:convert';
import 'http' as http;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'storage_service.dart';

class AuthService {
  static const String baseUrl = 'https://dummyjson.com/auth';
  final StorageService _storageService = StorageService();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<Map<String, dynamic>> loginWithApi(String username, String password) async {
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

  Future<Map<String, dynamic>> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return {'success': false, 'message': 'Google Sign-In cancelled'};

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;

      if (user != null) {
        final userData = {
          'firstName': user.displayName?.split(' ').first ?? 'Google',
          'lastName': user.displayName?.split(' ').last ?? 'User',
          'email': user.email,
          'image': user.photoURL,
          'accessToken': await user.getIdToken(),
        };
        await _storageService.saveToken(userData['accessToken']!);
        await _storageService.saveUserData(jsonEncode(userData));
        return {'success': true, 'userData': userData};
      }
      return {'success': false, 'message': 'Firebase user is null'};
    } catch (e) {
      return {'success': false, 'message': 'Google Sign-In error: $e'};
    }
  }

  Future<void> logout() async {
    await _storageService.clearSession();
    await _auth.signOut();
    await _googleSignIn.signOut();
  }
}
