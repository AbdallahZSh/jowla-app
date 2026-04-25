//يتبع هذا المنطق للسماح بالحذف والحساب التلقائي للسعر:
// cart_state.dart
import 'package:equatable/equatable.dart' show Equatable;
import 'package:flutter_bloc/flutter_bloc.dart' show Bloc;
import 'package:jowla_shop/features/cart/bloc/cart_event.dart';
import 'package:jowla_shop/features/products/models/product_model.dart';

class CartState extends Equatable {
  final List<ProductModel> items;
  const CartState({this.items = const []});

  // حساب السعر الإجمالي تلقائياً
  double get totalPrice => items.fold(0, (sum, item) => sum + item.price);

  @override
  List<Object?> get props => [items];
}

// cart_bloc.dart
class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState()) {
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