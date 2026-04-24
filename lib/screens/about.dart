// EXERCISE 1 — About Screen

// Rendered at path '/about'.
// Demonstrates context.pop() to go back one step in history.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Page'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'This is the About Page',
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            // ── context.pop() ─────────────────────────────
            // context.pop() removes this screen from the top
            // of the navigation stack and returns to whatever
            // was below it.
            //
            // IMPORTANT: context.pop() only works if there IS
            // a previous screen on the stack. If we used
            // context.go('/about') to get here, the stack was
            // replaced, so pop() might not work as expected —
            // that is why in Exercise 1 we provide an explicit
            // "Back to Home" button using context.go('/') as
            // a safe fallback.
            ElevatedButton(
              onPressed: () {
                // Try to pop; if the stack is empty go home
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go('/');
                }
              },
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
