import 'package:flutter/material.dart';

/// Exercise 5 – Debug & Fix Common UI Errors
/// Goal: Understand common layout issues and fix them.

class CommonUIFixes extends StatelessWidget {
  const CommonUIFixes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 5 – Common UI Fixes'),
      ),
      // SingleChildScrollView fixes overflow on small screens
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          // Ensure enough height to demonstrate Column/ListView issue if needed
          height: MediaQuery.of(context).size.height * 0.8,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Correct ListView inside Column using Expanded',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              
              // ListView inside Column must be wrapped in Expanded or have shrinkWrap: true
              Expanded(
                child: ListView(
                  children: const [
                    ListTile(leading: Icon(Icons.movie), title: Text('Movie A')),
                    ListTile(leading: Icon(Icons.movie), title: Text('Movie B')),
                    ListTile(leading: Icon(Icons.movie), title: Text('Movie C')),
                    ListTile(leading: Icon(Icons.movie), title: Text('Movie D')),
                  ],
                ),
              ),
              
              const SizedBox(height: 20),
              const Text(
                'Explanation:\n1. Use Expanded to give ListView a bound within Column.\n2. Use SingleChildScrollView to prevent bottom overflow.\n3. Call setState() to update UI on interaction.',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
