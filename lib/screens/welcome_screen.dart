import 'package:flutter/material.dart';
import '../theme/colors.dart';
import 'campus_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: navy,
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.school, size: 96, color: Color(0xFFE8A33D)),
                const SizedBox(height: 24),
                const Text('Welcome to our school',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                const Text('Explore the campus before your child\'s first day.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 16)),
                const SizedBox(height: 40),
                FilledButton(
                  style: FilledButton.styleFrom(
                      backgroundColor: Colors.white, foregroundColor: navy),
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const CampusScreen())),
                  child: const Text('Start the tour'),
                ),
              ]),
            ),
          ),
        ),
      );
}
