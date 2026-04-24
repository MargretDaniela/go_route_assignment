// EXERCISE 3 — Login Screen

// Rendered at path '/login'.
// This screen is shown automatically by the route guard when
// isLoggedIn == false. The user cannot reach any other screen
// until they tap "Login".
//
// HOW THE GUARD WORKS (recap from main.dart):
//   redirect callback checks: if (!loggedIn && !goingToLogin)
//   → returns '/login', sending the user here.


import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatelessWidget {
  // We receive the shared AuthService so we can call login().
  final AuthService authService;

  const LoginScreen({super.key, required this.authService});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        // No back button here — if you are on login you must
        // log in. The guard prevents going elsewhere.
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.lock_outline,
                  size: 72, color: Colors.deepPurple),
              const SizedBox(height: 24),
              const Text(
                'You must log in to continue.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 32),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  // Step 1: Mark the user as logged in via AuthService.
                  authService.login();
                  // login() calls notifyListeners() internally.

                  // Step 2: Navigate to home.
                  // CHALLENGE 2 NOTE: Because of refreshListenable,
                  // the router would redirect automatically even without
                  // this context.go() call. But we keep it here for
                  // immediate, explicit navigation feedback.
                  context.go('/');
                },
                child: const Text('Login', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
