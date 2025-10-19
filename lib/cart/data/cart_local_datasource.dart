import 'package:bloc_clean_code/cart/data/models/cart_item.dart';
import 'package:bloc_clean_code/core/db/cart_database.dart';
import 'package:sqflite/sqflite.dart';

abstract class CartLocalDataSource {
  Future<List<CartItem>> getCartItems();
  Future<void> insertItem(CartItem item);
  Future<void> updateItem(CartItem item);
  Future<void> deleteItem(String id);
  Future<void> clearCart();
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  CartLocalDataSourceImpl(this.dbInstance);
  final CartDatabase dbInstance;

  Future<Database> get _db async => dbInstance.database;

  @override
  Future<List<CartItem>> getCartItems() async {
    final db = await _db;
    final result = await db.query('cart_items');
    return result.map(CartItem.fromMap).toList();
  }

  @override
  Future<void> insertItem(CartItem item) async {
    final db = await _db;
    await db.insert(
      'cart_items',
      item.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> updateItem(CartItem item) async {
    final db = await _db;
    await db.update(
      'cart_items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  @override
  Future<void> deleteItem(String id) async {
    final db = await _db;
    await db.delete('cart_items', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> clearCart() async {
    final db = await _db;
    await db.delete('cart_items');
  }
}
