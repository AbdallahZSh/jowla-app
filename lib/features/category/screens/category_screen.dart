//هدفنا الآن هو إنشاء الشاشة التي ستعرض قائمة الفئات للمستخدم.
//
// سنقوم ببناء CategoryScreen، وهي الشاشة الأولى التي سيراها المستخدم عند فتح تطبيق "جولة".
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jowla_shop/features/cart/screens/cart_screen.dart';
import 'package:jowla_shop/features/category/bloc/category_bloc.dart';
import 'package:jowla_shop/features/category/bloc/category_event.dart';
import 'package:jowla_shop/features/category/bloc/category_state.dart';
import 'package:jowla_shop/features/products/bloc/product_bloc.dart';
import 'package:jowla_shop/features/products/bloc/product_event.dart';
import 'package:jowla_shop/features/products/data/product_repository.dart';
import 'package:jowla_shop/features/screens/product_screen.dart';

import '../../auth/presentation/screens/edit_profile_screen.dart';
import '../../cart/bloc/cart_bloc.dart';
import '../../cart/bloc/cart_event.dart';
import '../../cart/bloc/cart_state.dart';


class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('جولة - الفئات'),
        centerTitle: true,
        // إضافة أيقونة السلة مع الـ Badge هنا
        actions: [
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
                  IconButton(
                    icon: const Icon(Icons.person),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EditProfileScreen())),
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
      body: BlocBuilder<CategoryBloc, CategoryState>(
        builder: (context, state) {
          if (state is CategoryLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CategorySuccess) {
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.categories.length,
              itemBuilder: (context, index) {
                // استلام الكائن بالكامل من القائمة
                final category = state.categories[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    // ملاحظة: نفترض أن CategoryModel يحتوي على حقل name أو slug
                    title: Text(category.name),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BlocProvider(
                            create: (context) => ProductBloc(ProductRepository())
                              ..add(FetchProductsByCategory(category.slug)), // استخدام الـ slug للبحث
                            child: ProductScreen(categoryName: category.name),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          } else if (state is CategoryError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.cloud_off, size: 60, color: Colors.grey),
                  const SizedBox(height: 10),
                  Text(state.message, textAlign: TextAlign.center),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () => context.read<CategoryBloc>().add(FetchCategories()),
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          }
          return const Center(child: Text('ابدأ الجولة الآن!'));
        },
      ),
    );
  }
}