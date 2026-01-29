import 'package:flutter/material.dart';
import '../services/background_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Background Counter')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            BackgroundService.start();
          },
          child: const Text('Start Background Counter'),
        ),
      ),
    );
  }
}
