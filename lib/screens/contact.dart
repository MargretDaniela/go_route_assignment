// EXERCISE 1 — Contact Screen

// Rendered at path '/contact'.
// Mirrors About screen — shows context.pop() / context.go()
// for navigation back to home.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Page'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'This is the Contact Page',
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            // context.go('/') replaces the entire stack with
            // the home screen. No back button will appear.
            // This is fine for top-level screens.
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
