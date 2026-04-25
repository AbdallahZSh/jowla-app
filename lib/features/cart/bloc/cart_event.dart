//سيتحكم في السلة من أي مكان في التطبيق.
// cart_event.dartimport 'package:jowla_shop/features/products/models/product_model.dart';


import 'package:flutter_bloc/flutter_bloc.dart' show Bloc;
import 'package:jowla_shop/features/products/models/product_model.dart';

abstract class CartEvent {}
class AddToCart extends CartEvent { final ProductModel product; AddToCart(this.product); }
class RemoveFromCart extends CartEvent { final ProductModel product; RemoveFromCart(this.product); }

// cart_state.dart
class CartState {
  final List<ProductModel> items;
  CartState({this.items = const []});
  double get totalPrice => items.fold(0, (sum, item) => sum + item.price);
}

// cart_bloc.dart
class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState()) {
    on<AddToCart>((event, emit) {
      final updatedList = List<ProductModel>.from(state.items)..add(event.product);
      emit(CartState(items: updatedList));
    });
    on<RemoveFromCart>((event, emit) {
      final updatedList = List<ProductModel>.from(state.items)..remove(event.product);
      emit(CartState(items: updatedList));
    });
  }
}