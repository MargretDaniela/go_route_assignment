// ============================================================
// CHALLENGE 1 — ShellScaffold (Persistent Bottom Nav)
// ============================================================
// This widget IS the "shell" that wraps all three tabs.
// It never rebuilds when the user switches tabs — only the
// `child` (the active tab content) changes.
//
// HOW ShellRoute PASSES `child`:
//   In main.dart, ShellRoute's builder is:
//     builder: (context, state, child) => ShellScaffold(child: child)
//   The `child` parameter is whichever sub-route is currently
//   active: ShellHomeScreen, ExploreScreen, or ProfileScreen.
//   The bottom nav bar defined here persists across all of them.
// ============================================================

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ShellScaffold extends StatelessWidget {
  // `child` is the currently active tab widget, provided by
  // ShellRoute. It changes as the user taps different tabs.
  final Widget child;

  const ShellScaffold({super.key, required this.child});

  // Compute which tab index is currently selected based on
  // the current URL. This keeps the indicator in sync with
  // deep links and back-button navigation.
  int _selectedIndex(BuildContext context) {
    // GoRouterState.of(context).uri gives us the current path.
    final String location =
        GoRouterState.of(context).uri.toString();

    if (location.startsWith('/explore')) return 1;
    if (location.startsWith('/profile')) return 2;
    return 0; // default to Home tab
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // `child` renders the active tab. As the user switches
      // tabs, Flutter replaces this widget with the new screen
      // while the Scaffold (and bottom nav) stays alive.
      body: child,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex(context),

        // Highlight the selected tab in purple
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,

        onTap: (int index) {
          // context.go() replaces the current tab route.
          // We do NOT use push() here because switching tabs
          // should not stack — it should replace.
          switch (index) {
            case 0:
              context.go('/shell-home');
              break;
            case 1:
              context.go('/explore');
              break;
            case 2:
              context.go('/profile');
              break;
          }
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
