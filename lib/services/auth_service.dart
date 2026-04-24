// EXERCISE 3 & CHALLENGE 2 — AuthService

// AuthService manages whether the user is logged in or not.
//
// KEY CONCEPT — ChangeNotifier:
//   By extending ChangeNotifier we get the notifyListeners()
//   method. Every time we call it, any listener (including
//   GoRouter via refreshListenable) is notified and reacts.
//
// CHALLENGE 2 — refreshListenable:
//   We pass our AuthService instance to GoRouter's
//   refreshListenable parameter in main.dart. The router
//   listens to this object. When login() or logout() calls
//   notifyListeners(), the router automatically re-runs the
//   redirect callback — no manual navigation needed!


import 'package:flutter/material.dart';

class AuthService extends ChangeNotifier {
  // isLoggedIn is our single source of truth for auth state.
  // We start as false so the app lands on /login by default.
  bool isLoggedIn = false;

  // login() — called when the user taps "Login"
  void login() {
    isLoggedIn = true;

    // notifyListeners() is inherited from ChangeNotifier.
    // It signals the GoRouter to re-run its redirect callback.
    // The redirect will see isLoggedIn == true and allow
    // navigation to proceed (or redirect away from /login).
    notifyListeners();
  }

  // logout() — called when the user taps "Logout"
  void logout() {
    isLoggedIn = false;

    // Same idea: notifyListeners() triggers the router's
    // redirect. Now isLoggedIn is false so the redirect
    // callback sends the user to /login automatically.
    notifyListeners();
  }
}
