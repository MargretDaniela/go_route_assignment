// ============================================================
// CHALLENGE 1 — Article Detail Screen
// ============================================================
// Rendered at path '/shell-home/article/:id'.
// Pushed on top of ShellHomeScreen via context.push().
//
// Because this route is NESTED inside the ShellRoute in
// main.dart, the bottom navigation bar (from ShellScaffold)
// remains visible while reading this article. This is the
// key advantage ShellRoute gives us over a regular scaffold.
// ============================================================

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ArticleDetailScreen extends StatelessWidget {
  final String articleId;

  const ArticleDetailScreen({super.key, required this.articleId});

  static const Map<String, String> _articleTitles = {
    '1': 'Getting Started with Flutter',
    '2': 'Understanding go_router',
    '3': 'State Management in Flutter',
    '4': 'Building Beautiful UIs',
    '5': 'Flutter Web & Desktop',
  };

  @override
  Widget build(BuildContext context) {
    final String title =
        _articleTitles[articleId] ?? 'Unknown Article';

    return Scaffold(
      appBar: AppBar(
        title: Text('Article #$articleId'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        // Back arrow auto-appears because we used push() —
        // the previous route (ShellHomeScreen) is still in
        // the stack.
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Article ID from URL path parameter: $articleId',
              style: const TextStyle(color: Colors.grey),
            ),
            const Divider(height: 32),
            const Text(
              'Notice that the bottom navigation bar is still '
              'visible below. This is the ShellRoute at work — '
              'even though we pushed a new screen, the shell '
              'widget (ShellScaffold) wrapping everything did '
              'not rebuild, so the bottom nav persists.',
              style: TextStyle(fontSize: 15, height: 1.6),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => context.pop(),
              child: const Text('← Back to Article List'),
            ),
          ],
        ),
      ),
    );
  }
}
