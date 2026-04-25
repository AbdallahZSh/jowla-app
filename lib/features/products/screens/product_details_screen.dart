//المرحلة النهائية من دورة حياة المستخدم داخل التطبيق: شاشة تفاصيل المنتج (Product Details Screen). هذه الشاشة هي التي تقنع المستخدم بالشراء، لذا سنركز فيها على إظهار الصورة بشكل كبير، الوصف الكامل، والسعر بوضوح.
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jowla_shop/features/cart/screens/cart_screen.dart';
import 'package:jowla_shop/features/products/models/product_model.dart';

import '../../cart/bloc/cart_event.dart';


class ProductDetailsScreen extends StatelessWidget {
  final ProductModel product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل المنتج'),
        actions: [
          // إضافة أيقونة السلة مع الـ Badge في شاشة التفاصيل
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              return Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const CartScreen()),
                      );
                    },
                  ),
                  if (state.items.isNotEmpty)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                        child: Text(
                          '${state.items.length}',
                          style: const TextStyle(color: Colors.white, fontSize: 10),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // صورة المنتج
            Image.network(
              product.thumbnail,
              width: double.infinity,
              height: 300,
              fit: BoxFit.contain,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),

                  // عرض التقييم وحالة المخزون (مطلب في التكليف)
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      Text(' ${product.rating}  |  '),
                      Text(
                        product.stock > 0 ? 'في المخزن (${product.stock})' : 'نفذت الكمية',
                        style: TextStyle(color: product.stock > 0 ? Colors.green : Colors.red),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text('${product.price} \$', style: const TextStyle(fontSize: 22, color: Colors.blueAccent, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  const Text('الوصف:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(product.description, style: const TextStyle(fontSize: 16, color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      ),
      // منطق زر الإضافة أو الحذف (مطلب أساسي في التكليف)
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<CartBloc, CartState>(
          builder: (context, state) {
            // التحقق إذا كان المنتج موجوداً بالفعل في السلة
            final bool isInCart = state.items.any((item) => item.id == product.id);

            return ElevatedButton(
              onPressed: () {
                if (isInCart) {
                  context.read<CartBloc>().add(RemoveFromCart(product));
                } else {
                  context.read<CartBloc>().add(AddToCart(product));
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: isInCart ? Colors.red : Colors.orange,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: Text(
                isInCart ? 'حذف من السلة' : 'إضافة إلى السلة',
                style: const TextStyle(fontSize: 18, color: Colors.white),
              ),
            );
          },
        ),
      ),
    );
  }
}