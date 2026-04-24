// EXERCISE 1 — Home Screen
// This is the root screen rendered at path '/'.
// It demonstrates context.go() for top-level navigation and
// also provides links to Exercise 2 and Challenge 1 screens.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  '📘 EXERCISE 1 — Basic Routes',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.deepPurple),
                ),
                const SizedBox(height: 12),

                // ── context.go() ──────────────────────────
                // context.go() REPLACES the current route.
                // There is NO back button — the stack is cleared.
                // Use this for top-level navigation like tabs
                // or switching between main sections.
                ElevatedButton(
                  onPressed: () => context.go('/about'),
                  child: const Text('Go to About Page'),
                ),

                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: () => context.go('/contact'),
                  child: const Text('Go to Contact Page'),
                ),

                const Divider(height: 40),

                const Text(
                  ' EXERCISE 2 — Products & Search',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.deepPurple),
                ),
                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: () => context.go('/products'),
                  child: const Text('Go to Product List'),
                ),

                const SizedBox(height: 12),

                // Navigate with a query string: /search?q=flutter
                // The SearchScreen reads ?q= from the URL.
                ElevatedButton(
                  onPressed: () => context.go('/search?q=flutter'),
                  child: const Text('Search for "flutter"'),
                ),

                const Divider(height: 40),

                const Text(
                  'EXERCISE 3 — Auth / Dashboard',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.deepPurple),
                ),
                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: () => context.go('/dashboard'),
                  child: const Text('Go to Dashboard'),
                ),

                const Divider(height: 40),

                const Text(
                  'CHALLENGE 1 — Bottom Nav (ShellRoute)',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.deepPurple),
                ),
                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: () => context.go('/shell-home'),
                  child: const Text('Open Shell App'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
