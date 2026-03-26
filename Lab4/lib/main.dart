import 'package:flutter/material.dart';
import 'core_widgets_demo.dart';
import 'exercise2.dart';
import 'exercise3.dart';
import 'exercise4.dart';
import 'exercise5.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Theme state management
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab 4 - Flutter UI',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: _themeMode,
      home: MainMenu(
        isDarkMode: _themeMode == ThemeMode.dark,
        onThemeToggle: _toggleTheme,
      ),
    );
  }
}

class MainMenu extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const MainMenu({
    super.key,
    required this.isDarkMode,
    required this.onThemeToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 4 – Flutter UI Fundament...'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMenuTile(
            context,
            'Exercise 1 – Core Widgets Demo',
            const CoreWidgetsDemo(),
          ),
          _buildMenuTile(
            context,
            'Exercise 2 – Input Controls Demo',
            const InputControlsDemo(),
          ),
          _buildMenuTile(
            context,
            'Exercise 3 – Layout Demo',
            const LayoutDemo(),
          ),
          _buildMenuTile(
            context,
            'Exercise 4 – App Structure & Theme',
            AppStructureDemo(
              onThemeToggle: onThemeToggle,
              isDarkMode: isDarkMode,
            ),
          ),
          _buildMenuTile(
            context,
            'Exercise 5 – Common UI Fixes',
            const CommonUIFixes(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuTile(BuildContext context, String title, Widget screen) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screen),
          );
        },
      ),
    );
  }
}
