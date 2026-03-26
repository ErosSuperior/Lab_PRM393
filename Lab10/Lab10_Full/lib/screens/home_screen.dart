import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userData = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    final authService = AuthService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            onPressed: () async {
              await authService.logout();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/login');
              }
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (userData?['image'] != null)
                CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage(userData!['image']),
                )
              else
                const Icon(Icons.account_circle, size: 120, color: Colors.grey),
              const SizedBox(height: 24),
              Text(
                'Welcome, ${userData?['firstName'] ?? 'User'} ${userData?['lastName'] ?? ''}!',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(userData?['email'] ?? 'No email provided', style: const TextStyle(fontSize: 16, color: Colors.blueGrey)),
              const SizedBox(height: 32),
              const Divider(),
              const SizedBox(height: 16),
              const Text(
                'All features integrated successfully:\n- API Authentication\n- Google Sign-In\n- Session Persistence\n- Local Notifications',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
