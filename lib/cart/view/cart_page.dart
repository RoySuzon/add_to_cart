import 'package:bloc_clean_code/cart/data/models/product.dart';
import 'package:bloc_clean_code/cart/providers/cart_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartNotifierProvider);
    final notifier = ref.read(cartNotifierProvider.notifier);

    final products = [
      Product(id: '1', name: 'Laptop', price: 1000),
      Product(id: '2', name: 'Phone', price: 600),
      Product(id: '3', name: 'Watch', price: 200),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('SQLite Cart (Clean Architecture)')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: products.length,
              itemBuilder: (_, i) {
                final p = products[i];
                return ListTile(
                  title: Text(p.name),
                  subtitle: Text('\$${p.price}'),
                  trailing: ElevatedButton(
                    onPressed: () => notifier.addToCart(p),
                    child: const Text('Add'),
                  ),
                );
              },
            ),
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: cart.length,
              itemBuilder: (_, i) {
                final item = cart[i];
                return ListTile(
                  title: Text(item.product.name),
                  subtitle: Text(
                    'Qty: ${item.quantity} | Total: \$${item.totalPrice.toStringAsFixed(2)}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () => notifier.removeFromCart(item.product),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () => notifier.addToCart(item.product),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'Total: \$${notifier.totalPrice.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: notifier.clearCart,
                  child: const Text('Clear Cart'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
