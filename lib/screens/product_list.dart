// ============================================================
// EXERCISE 2 — Product List Screen
// ============================================================
// Rendered at path '/products'.
// Shows 5 product buttons. Each button navigates to
// /product/:id using context.push() so the back button works.
// ============================================================

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  // A simple in-memory list of products.
  // In a real app this would come from an API or database.
  static const List<String> _products = [
    'Wireless Headphones',
    'Mechanical Keyboard',
    'USB-C Hub',
    'Webcam HD',
    'Laptop Stand',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _products.length,
        itemBuilder: (context, index) {
          // index goes 0, 1, 2, 3, 4 — we use index + 1 as
          // the product ID so IDs start at 1 not 0.
          final int productId = index + 1;
          final String productName = _products[index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ElevatedButton(
              onPressed: () {
                // ── context.push() ────────────────────────
                // context.push() puts the new route ON TOP of
                // the current stack. The back button will
                // appear automatically so the user can return
                // to this list. Use push() for detail screens.
                //
                // The path '/product/$productId' becomes e.g.
                // '/product/1', '/product/2', etc. go_router
                // matches the ':id' parameter in the route
                // definition and passes '1' / '2' etc. via
                // state.pathParameters['id'].
                context.push('/product/$productId');
              },
              child: Text('$productName (ID: $productId)'),
            ),
          );
        },
      ),
    );
  }
}
