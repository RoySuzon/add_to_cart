// import 'package:bloc_clean_code/cart/data/cart_local_datasource.dart';
// import 'package:bloc_clean_code/cart/data/models/cart_item.dart';
// import 'package:bloc_clean_code/cart/data/models/product.dart';
// import 'package:uuid/uuid.dart';

// class CartRepository {
//   CartRepository(this.localDataSource);
//   final CartLocalDataSource localDataSource;

//   Future<List<CartItem>> getCartItems() async {
//     return localDataSource.getCartItems();
//   }

//   Future<void> addToCart(Product product) async {
//     final items = await localDataSource.getCartItems();
//     final index = items.indexWhere((e) => e.product.id == product.id);

//     if (index != -1) {
//       final updated = items[index].copyWith(
//         quantity: items[index].quantity + 1,
//       );
//       await localDataSource.updateItem(updated);
//     } else {
//       final newItem = CartItem(
//         id: const Uuid().v4(),
//         product: product,
//         quantity: 1,
//       );
//       await localDataSource.insertItem(newItem);
//     }
//   }

//   Future<void> removeFromCart(Product product) async {
//     final items = await localDataSource.getCartItems();
//     final index = items.indexWhere((e) => e.product.id == product.id);
//     if (index == -1) return;

//     final item = items[index];
//     if (item.quantity > 1) {
//       final updated = item.copyWith(quantity: item.quantity - 1);
//       await localDataSource.updateItem(updated);
//     } else {
//       await localDataSource.deleteItem(item.id);
//     }
//   }

//   Future<void> clearCart() async {
//     await localDataSource.clearCart();
//   }
// }
