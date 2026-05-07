//سنقوم الآن ببناء شاشة المنتجات (Product Screen). هذه الشاشة ستعرض المنتجات في شكل شبكة (Grid) أنيقة، حيث يظهر لكل منتج صورته، اسمه، وسعره.
//
// بما أننا نستخدم Bloc، سنستخدم BlocBuilder لكي تتحدث الشاشة تلقائياً بمجرد وصول البيانات.
//----------------------------------------------------------------
//كيف نربط الشاشتين ببعض؟ (الخطوة السحرية)
// الآن نحتاج عندما يضغط المستخدم على فئة في CategoryScreen أن ننتقل لـ ProductScreen.
//
// اذهب لملف lib/features/category/screens/category_screen.dart وابحث عن الـ ListTile أو الـ InkWell المسؤول عن الفئة، واجعله هكذا:
//----------------------------------------------------------------
//شرح سريع لمكونات الشاشة:
// GridView.builder: أفضل طريقة لعرض المنتجات في المتاجر لأنها تستهلك ذاكرة قليلة (تعرض فقط ما يظهر على الشاشة).
//
// ClipRRect: استخدمناها لكي نجعل حواف الصورة دائرية لتتناسب مع شكل الكارت (Card).
//
// Image.network: لجلب صورة المنتج من الرابط الذي يوفره الـ API.
//
// BlocBuilder: هو "المراقب"؛ بمجرد أن يغير الـ Bloc الحالة من Loading إلى Loaded يقوم بإعادة رسم الشاشة بالبيانات الجديدة.
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jowla_shop/features/cart/screens/cart_screen.dart';
import 'package:jowla_shop/features/products/bloc/product_bloc.dart';
import 'package:jowla_shop/features/products/bloc/product_event.dart'; // أضفنا هذا الاستيراد للأحداث
import 'package:jowla_shop/features/products/bloc/product_state.dart';
import 'package:jowla_shop/features/products/screens/product_details_screen.dart';

import '../cart/bloc/cart_bloc.dart';
import '../cart/bloc/cart_state.dart';


class ProductScreen extends StatelessWidget {
  final String categoryName;

  const ProductScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('منتجات $categoryName'),
        centerTitle: true,
        actions: [
          // BlocBuilder لمراقبة حالة السلة وتحديث الـ Badge تلقائياً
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
                  // اظهر الدائرة الحمراء فقط إذا كانت السلة ليست فارغة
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
                          textAlign: TextAlign.center, // تم التصحيح هنا
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
        // شريط البحث المطلوب في التكليف (Local Search)
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            child: TextField(
              onChanged: (value) {
                // فلترة المنتجات محلياً دون طلب API جديد
                context.read<ProductBloc>().add(SearchProducts(value));
              },
              decoration: InputDecoration(
                hintText: 'ابحث عن منتج في هذه الفئة...',
                prefixIcon: const Icon(Icons.search, color: Colors.blueAccent),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
      ),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          else if (state is ProductLoaded) {
            if (state.products.isEmpty) {
              return const Center(
                child: Text('لم يتم العثور على منتجات مطابقة'),
              );
            }

            return GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: state.products.length,
              itemBuilder: (context, index) {
                final product = state.products[index];

                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailsScreen(product: product),
                      ),
                    );
                  },
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                            child: Image.network(
                              product.thumbnail,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.broken_image, size: 50),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${product.price} \$',
                                style: const TextStyle(
                                    color: Colors.blueAccent,
                                    fontWeight: FontWeight.bold
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          else if (state is ProductError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 60),
                  const SizedBox(height: 10),
                  Text(state.message),
                  const SizedBox(height: 10),
                  // زر إعادة المحاولة المطلوب من الـ Mentor
                  ElevatedButton(
                    onPressed: () {
                      context.read<ProductBloc>().add(FetchProductsByCategory(categoryName));
                    },
                    child: const Text('إعادة المحاولة'),
                  )
                ],
              ),
            );
          }

          return const Center(child: Text('ابدأ باكتشاف المنتجات'));
        },
      ),
    );
  }
}