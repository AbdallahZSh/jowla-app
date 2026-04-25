//هذا الملف يخبر الـ Bloc بما يجب فعله.
import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// الحدث المسؤول عن طلب المنتجات بناءً على اسم الفئة
class FetchProductsByCategory extends ProductEvent {
  final String categoryName;

  FetchProductsByCategory(this.categoryName);

  @override
  List<Object?> get props => [categoryName];
}
class SearchProducts extends ProductEvent {
  final String query;
  SearchProducts(this.query);

  @override
  List<Object?> get props => [query];
}