// import 'dart:async';
// import 'package:bloc/bloc.dart';
// import 'package:bloc_clean_code/cart/data/models/cart_item.dart';
// import 'package:bloc_clean_code/cart/data/models/product.dart';
// import 'package:bloc_clean_code/cart/data/repositoy/cart_repository_impl.dart';
// import 'package:meta/meta.dart';

// part 'cart_event.dart';
// part 'cart_state.dart';

// class CartBloc extends Bloc<CartEvent, CartState> {
//   CartBloc(this.repo) : super(CartState(cart: repo.cart)) {
//     on<AddOrUpdateProduct>(_addOrUpdateCart);
//     on<RmoveByProductId>(_removeFromCart);
//   }

//   FutureOr<void> _addOrUpdateCart(
//     AddOrUpdateProduct event,
//     Emitter<CartState> emit,
//   ) {
//     final newCart = repo.addOrUpdateCart(event.product);
//     emit(state.copyWith(cart: newCart, loading: false));
//   }

//   FutureOr<void> _removeFromCart(
//     RmoveByProductId event,
//     Emitter<CartState> emit,
//   ) {
//     final newCart = repo.removeFromCart(event.productId);
//     emit(state.copyWith(cart: newCart, loading: false));
//   }

//   final CartRepositoryImpl repo;
// }
