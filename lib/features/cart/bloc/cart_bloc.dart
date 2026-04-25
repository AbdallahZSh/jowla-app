//ملف المحرك
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jowla_shop/features/cart/bloc/cart_event.dart';
import 'package:jowla_shop/features/products/models/product_model.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState()) {
    on<AddToCart>((event, emit) {
      final updatedList = List<ProductModel>.from(state.items)..add(event.product);
      emit(CartState(items: updatedList));
    });

    on<RemoveFromCart>((event, emit) {
      final updatedList = List<ProductModel>.from(state.items)
        ..removeWhere((item) => item.id == event.product.id);
      emit(CartState(items: updatedList));
    });
  }
}