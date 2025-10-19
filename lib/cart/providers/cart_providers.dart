import 'package:bloc_clean_code/cart/data/cart_local_datasource.dart';
import 'package:bloc_clean_code/cart/data/models/cart_item.dart';
import 'package:bloc_clean_code/cart/domain/repositoy/cart_repository.dart';
import 'package:bloc_clean_code/cart/notifier/cart_notifier.dart';
import 'package:bloc_clean_code/core/db/cart_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

// ✅ Database Provider
final Provider<CartDatabase> cartDatabaseProvider = Provider(
  (ref) => CartDatabase.instance,
);

// ✅ Local Data Source Provider
final Provider<CartLocalDataSourceImpl> cartLocalDataSourceProvider = Provider((
  ref,
) {
  final db = ref.watch(cartDatabaseProvider);
  return CartLocalDataSourceImpl(db);
});

// ✅ Repository Provider
final Provider<CartRepository> cartRepositoryProvider = Provider((ref) {
  final dataSource = ref.watch(cartLocalDataSourceProvider);
  return CartRepository(dataSource);
});

// ✅ Notifier Provider
final cartNotifierProvider =
    StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
      final repo = ref.watch(cartRepositoryProvider);
      return CartNotifier(repo);
    });
