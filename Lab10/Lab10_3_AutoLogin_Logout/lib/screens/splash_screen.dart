import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import 'dart:convert';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final StorageService _storageService = StorageService();

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  void _checkLoginStatus() async {
    await Future.delayed(const Duration(seconds: 2));
    final token = await _storageService.getToken();
    final userDataJson = await _storageService.getUserData();

    if (mounted) {
      if (token != null && userDataJson != null) {
        final userData = jsonDecode(userDataJson);
        Navigator.pushReplacementNamed(context, '/home', arguments: userData);
      } else {
        Navigator.pushReplacementNamed(context, '/login');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FlutterLogo(size: 100),
            SizedBox(height: 24),
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Checking Session...', style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
