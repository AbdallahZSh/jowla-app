//ملف المحرك
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_event.dart';
import 'cart_state.dart';
import 'package:jowla_shop/features/products/models/product_model.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState()) {

    on<AddToCart>((event, emit) {
      final updatedList = List<ProductModel>.from(state.items)
        ..add(event.product);

      emit(CartState(items: updatedList));
    });

    on<RemoveFromCart>((event, emit) {
      final updatedList = List<ProductModel>.from(state.items)
        ..removeWhere((item) => item.id == event.product.id);

      emit(CartState(items: updatedList));
    });

  }
}