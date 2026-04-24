// ============================================================
// EXERCISE 2 BONUS — Search Screen
// ============================================================
// Rendered at path '/search'.
// Reads a QUERY STRING parameter from the URL.
//
// REMINDER — how query parameters work:
//   Navigation call:  context.go('/search?q=flutter')
//   In GoRoute builder: state.uri.queryParameters['q'] == 'flutter'
//   Passed into this widget as: query = 'flutter'
//
// Query parameters appear AFTER '?' in the URL and are
// key=value pairs. They are optional — unlike path parameters
// they don't have to be present for the route to match.
// ============================================================

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SearchScreen extends StatelessWidget {
  // The search query read from ?q= in the URL.
  // Empty string is the safe default when no query was given.
  final String query;

  const SearchScreen({super.key, required this.query});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Results'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Query parameter from URL:',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              Text(
                query.isEmpty ? '(no query given)' : '"$query"',
                style: const TextStyle(
                    fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Full URL was: /search?q=$query',
                style:
                    const TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () => context.pop(),
                child: const Text('← Go Back'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
