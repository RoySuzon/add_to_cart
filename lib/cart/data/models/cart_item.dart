import 'package:bloc_clean_code/cart/data/models/product.dart';

class CartItem {
  const CartItem({
    required this.id,
    required this.product,
    required this.quantity,
  });

  /// ✅ Fix here: rebuild Product from those fields
  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      id: map['id'] as String,
      product: Product(
        id: map['productId'] as String,
        name: map['productName'] as String,
        price: map['productPrice'] as double,
      ),
      quantity: map['quantity'] as int,
    );
  }
  final String id;
  final Product product;
  final int quantity;

  double get totalPrice => product.price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      id: id,
      product: product,
      quantity: quantity ?? this.quantity,
    );
  }

  /// ✅ Fix here: store flattened product fields
  Map<String, dynamic> toMap() => {
    'id': id,
    'productId': product.id,
    'productName': product.name,
    'productPrice': product.price,
    'quantity': quantity,
  };
}
