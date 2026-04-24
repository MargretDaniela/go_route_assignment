// CHALLENGE 1 — Shell Home Tab (/shell-home)
// This is Tab 0 inside the ShellRoute.
// It shows a list of articles. Tapping one uses context.push()
// to navigate to /shell-home/article/:id.
//
// KEY POINT about nested routes in ShellRoute:
//   The article detail route is declared as a CHILD of the
//   /shell-home route in main.dart. This means it is still
//   INSIDE the shell — the bottom nav bar remains visible
//   even when viewing an article. This is the core benefit
//   of ShellRoute over a plain bottom navigation bar.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ShellHomeScreen extends StatelessWidget {
  const ShellHomeScreen({super.key});

  static const List<String> _articles = [
    'Getting Started with Flutter',
    'Understanding go_router',
    'State Management in Flutter',
    'Building Beautiful UIs',
    'Flutter Web & Desktop',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Tab'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        // No back arrow — this is a top-level tab.
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _articles.length,
        itemBuilder: (context, index) {
          final int articleId = index + 1;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.deepPurple,
                child: Text(
                  '$articleId',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(_articles[index]),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // context.push() stacks the article detail ON
                // TOP. Because this nested route is inside the
                // ShellRoute, the bottom nav bar stays visible.
                // The user can pop back to this list with the
                // back arrow in the AppBar.
                context.push('/shell-home/article/$articleId');
              },
            ),
          );
        },
      ),
    );
  }
}
