import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('UTH SmartTasks - Home')),
      body: const Center(
        child: Text(
          'Welcome to UTH SmartTasks!',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
