import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:jowla_shop/features/products/models/product_model.dart';
import 'package:jowla_shop/features/cart/screens/cart_screen.dart';

import 'package:jowla_shop/features/cart/bloc/cart_bloc.dart';
import 'package:jowla_shop/features/cart/bloc/cart_state.dart';
import 'package:jowla_shop/features/cart/bloc/cart_event.dart';

import '../../../core/di/injection.dart';

class ProductDetailsScreen extends StatelessWidget {
  final ProductModel product;

  const ProductDetailsScreen({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // ================= APP BAR =================
      appBar: AppBar(
        title: const Text('تفاصيل المنتج'),

        actions: [
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {

              final items = state.items;

              return Stack(
                alignment: Alignment.center,
                children: [

                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CartScreen(),
                        ),
                      );
                    },
                  ),

                  if (items.isNotEmpty)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          '${items.length}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),

      // ================= BODY =================
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Image.network(
              product.thumbnail,
              width: double.infinity,
              height: 300,
              fit: BoxFit.contain,
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    product.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    '${product.price} \$',
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    product.description,
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // ================= BOTTOM BAR =================
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<CartBloc, CartState>(
          builder: (context, state) {

            final items = state.items;

            final isInCart = items.any(
                  (item) => item.id == product.id,
            );

            return ElevatedButton(
              onPressed: () {
                if (isInCart) {
                  context.read<CartBloc>().add(
                    RemoveFromCart(product),
                  );
                } else {
                  context.read<CartBloc>().add(
                    AddToCart(product),
                  );
                }
              },

              style: ElevatedButton.styleFrom(
                backgroundColor:
                isInCart ? Colors.red : Colors.orange,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              child: Text(
                isInCart
                    ? 'حذف من السلة'
                    : 'إضافة إلى السلة',
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}