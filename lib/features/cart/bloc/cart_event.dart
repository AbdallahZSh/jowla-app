//سيتحكم في السلة من أي مكان في التطبيق.
// cart_event.dartimport 'package:jowla_shop/features/products/models/product_model.dart';

import 'package:jowla_shop/features/products/models/product_model.dart';

abstract class CartEvent {}

class AddToCart extends CartEvent {
  final ProductModel product;
  AddToCart(this.product);
}

class RemoveFromCart extends CartEvent {
  final ProductModel product;
  RemoveFromCart(this.product);
}