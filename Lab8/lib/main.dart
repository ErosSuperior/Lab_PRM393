import 'package:flutter/material.dart';
import 'screens/post_list_screen.dart';

void main() {
  runApp(const NetworkingApp());
}

class NetworkingApp extends StatelessWidget {
  const NetworkingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab 8 - Networking',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const PostListScreen(),
    );
  }
}
