// ============================================================
// EXERCISE 2 — Product Detail Screen
// ============================================================
// Rendered at path '/product/:id'.
// Receives the productId that was extracted from the URL path
// parameter by the GoRoute builder in main.dart.
//
// REMINDER — how path parameters work:
//   Route definition:  path: '/product/:id'
//   Navigation call:   context.push('/product/3')
//   In GoRoute builder: state.pathParameters['id'] == '3'
//   Passed into this widget as: productId = '3'
// ============================================================

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProductDetailScreen extends StatelessWidget {
  // productId is the value extracted from the URL path,
  // e.g. '1', '2', '3', etc.
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  // A simple lookup map to show realistic product names.
  static const Map<String, String> _productNames = {
    '1': 'Wireless Headphones',
    '2': 'Mechanical Keyboard',
    '3': 'USB-C Hub',
    '4': 'Webcam HD',
    '5': 'Laptop Stand',
  };

  @override
  Widget build(BuildContext context) {
    // Look up the product name. If the ID is unknown, show a
    // fallback so the app doesn't crash.
    final String name = _productNames[productId] ?? 'Unknown Product';

    return Scaffold(
      appBar: AppBar(
        title: Text('Product #$productId'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        // AppBar automatically shows a back arrow because we
        // used context.push() to get here (stack is not empty).
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Show the product ID read from the URL
              Text(
                'Product ID: $productId',
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                name,
                style:
                    const TextStyle(fontSize: 18, color: Colors.deepPurple),
              ),
              const SizedBox(height: 8),
              Text(
                'URL was: /product/$productId',
                style:
                    const TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 32),

              // context.pop() goes back to the product list.
              // This works because we used push() to get here.
              ElevatedButton(
                onPressed: () => context.pop(),
                child: const Text('← Back to Products'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
