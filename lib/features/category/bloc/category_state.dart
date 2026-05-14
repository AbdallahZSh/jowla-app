//هنا نحدد "ماذا سيظهر على الشاشة؟" (تحميل، نجاح، أو خطأ) .
import 'package:equatable/equatable.dart';
import '../models/category_model.dart';

sealed class CategoryState extends Equatable {
  @override
  List<Object> get props => [];
}

class CategoryInitial extends CategoryState {}
class CategoryLoading extends CategoryState {} // حالة ظهور الـ Spinner [cite: 14]
class CategorySuccess extends CategoryState { // حالة وصول البيانات بنجاح
  final List<CategoryModel> categories;
  CategorySuccess(this.categories);

  @override
  List<Object> get props => [categories];
}
class CategoryError extends CategoryState { // حالة حدوث خطأ [cite: 15]
  final String message;
  CategoryError(this.message);

  @override
  List<Object> get props => [message];
}