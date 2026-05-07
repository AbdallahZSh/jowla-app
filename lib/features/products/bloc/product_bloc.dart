//عصب المتجر وهو الـ Product Bloc. هذا الجزء هو المسؤول عن استقبال "اسم الفئة" التي ضغط عليها المستخدم، ثم الذهاب للإنترنت وجلب المنتجات التابعة لها.
//المحرك الرئيسي (Product Bloc) الذي يربط كل شيء معاً.
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jowla_shop/core/errors/exceptions.dart';
import 'package:jowla_shop/features/products/models/product_model.dart';
import 'product_event.dart';
import 'product_state.dart';
import '../data/product_repository.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository repository;

  // نستخدم هذه القائمة لتخزين المنتجات الأصلية القادمة من السيرفر
  // حتى نتمكن من البحث فيها محلياً دون خسارة البيانات الأصلية
  List<ProductModel> _allProducts = [];

  ProductBloc(this.repository) : super(ProductInitial()) {

    // 1. حدث جلب المنتجات من الـ API
    on<FetchProductsByCategory>((event, emit) async {
      emit(ProductLoading());
      try {
        final products = await repository.getProductsByCategory(event.categoryName);
        _allProducts = products; // حفظ البيانات في الذاكرة للبحث المحلي لاحقاً
        emit(ProductLoaded(products));
        // داخل الـ Bloc في حدث FetchProductsByCategory
      } catch (e) {
        if (e is NetworkTimeoutException) {
          emit(ProductError(e.message));
        } else if (e is ServerException) {
          emit(ProductError(e.message));
        } else {
          emit(ProductError("فشل في جلب البيانات، يرجى المحاولة لاحقاً."));
        }
      }
    });

    // 2. حدث البحث المحلي (بدون طلب جديد من السيرفر)
    on<SearchProducts>((event, emit) {
      // لا ننفذ البحث إلا إذا كانت الحالة الحالية هي نجاح (Loaded)
      if (state is ProductLoaded || state is ProductInitial) {
        if (event.query.isEmpty) {
          // إذا كان مربع البحث فارغاً، نعيد القائمة الأصلية كاملة
          emit(ProductLoaded(_allProducts));
        } else {
          // فلترة المنتجات بناءً على العنوان
          final filteredList = _allProducts.where((product) =>
              product.title.toLowerCase().contains(event.query.toLowerCase())
          ).toList();

          emit(ProductLoaded(filteredList));
        }
      }
    });
  }
}