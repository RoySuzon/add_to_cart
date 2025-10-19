import 'package:bloc_clean_code/cart/data/models/cart_item.dart';
import 'package:bloc_clean_code/cart/data/models/product.dart';
import 'package:bloc_clean_code/cart/domain/repositoy/cart_repository.dart';
import 'package:flutter_riverpod/legacy.dart';

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier(this.repository) : super([]) {
    loadCart();
  }
  final CartRepository repository;

  Future<void> loadCart() async {
    state = await repository.getCartItems();
  }

  Future<void> addToCart(Product product) async {
    await repository.addToCart(product);
    await loadCart();
  }

  Future<void> removeFromCart(Product product) async {
    await repository.removeFromCart(product);
    await loadCart();
  }

  Future<void> clearCart() async {
    await repository.clearCart();
    state = [];
  }

  double get totalPrice => state.fold(0, (sum, item) => sum + item.totalPrice);
}
