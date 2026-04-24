// ============================================================
// EXERCISE 3 — Dashboard Screen
// ============================================================
// Rendered at path '/dashboard'.
// This screen is protected — the route guard in main.dart
// redirects unauthenticated users to /login before they can
// ever see this widget.
//
// It also contains the Logout button which:
//   1. Calls authService.logout() → sets isLoggedIn = false
//      and calls notifyListeners()
//   2. The router's refreshListenable detects the change and
//      re-runs redirect, which sends the user to /login.
// ============================================================

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/auth_service.dart';

class DashboardScreen extends StatelessWidget {
  final AuthService authService;

  const DashboardScreen({super.key, required this.authService});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.dashboard,
                  size: 72, color: Colors.deepPurple),
              const SizedBox(height: 16),
              const Text(
                '✅ You are logged in!',
                style:
                    TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'This screen is protected. Only authenticated\nusers can see it.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 32),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 32, vertical: 16),
                ),
                onPressed: () {
                  // authService.logout() sets isLoggedIn = false
                  // and calls notifyListeners().
                  // GoRouter (via refreshListenable) picks up the
                  // change and re-runs redirect, which returns
                  // '/login' because isLoggedIn is now false.
                  // The router then navigates to /login automatically.
                  authService.logout();

                  // Explicit navigation as a safe fallback.
                  context.go('/login');
                },
                child: const Text('Logout',
                    style: TextStyle(fontSize: 16)),
              ),

              const SizedBox(height: 16),

              TextButton(
                onPressed: () => context.go('/'),
                child: const Text('← Back to Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
