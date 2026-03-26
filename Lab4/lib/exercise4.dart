import 'package:flutter/material.dart';

/// Exercise 4 – App Structure with Scaffold, AppBar, FAB & Theme
/// Goal: Practice building a complete screen structure and theming.

class AppStructureDemo extends StatelessWidget {
  final VoidCallback onThemeToggle;
  final bool isDarkMode;

  const AppStructureDemo({
    super.key,
    required this.onThemeToggle,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 4 – App Structure'),
        actions: [
          Row(
            children: [
              const Text('Dark'),
              Switch(
                value: isDarkMode,
                onChanged: (_) => onThemeToggle(),
              ),
            ],
          ),
        ],
      ),
      body: const Center(
        child: Text(
          'This is a simple screen with theme toggle.',
          textAlign: TextAlign.center,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
