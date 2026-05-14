//يتبع هذا المنطق للسماح بالحذف والحساب التلقائي للسعر:
// cart_state.dart
import 'package:equatable/equatable.dart';
import 'package:jowla_shop/features/products/models/product_model.dart';

class CartState extends Equatable {
  final List<ProductModel> items;

  const CartState({this.items = const []});

  double get totalPrice =>
      items.fold(0, (sum, item) => sum + item.price);

  @override
  List<Object?> get props => [items];
}