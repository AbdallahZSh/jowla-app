//لماذا هذه الخطوة مهمة؟
//
// فصل المسؤوليات: الشاشة لا تعرف كيف يتم جلب البيانات، هي فقط تطلب من الـ Bloc.
//
//
// إدارة الحالات: نضمن أن المستخدم سيرى "Spinner" أثناء التحميل، ورسالة خطأ واضحة إذا انقطع الإنترنت
//ملف العقل المدبر: category_bloc.dart
// هذا هو الملف الذي يربط كل شيء ببعضه
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jowla_shop/features/category/data/category_repository.dart';
import 'package:jowla_shop/features/category/bloc/category_event.dart';
import 'package:jowla_shop/features/category/bloc/category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final CategoryRepository repository;

  CategoryBloc(this.repository) : super(CategoryInitial()) {
    on<FetchCategories>((event, emit) async {
      emit(CategoryLoading()); // أخبر الشاشة أن تبدأ التحميل
      try {
        final categories = await repository.fetchCategories(); // اطلب البيانات من الريبوزيتوري [cite: 8]
        emit(CategorySuccess(categories)); // أرسل البيانات للشاشة
      } catch (e) {
        emit(CategoryError(e.toString())); // أرسل رسالة الخطأ
      }
    });
  }
}