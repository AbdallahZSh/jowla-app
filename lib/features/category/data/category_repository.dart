//Repository: أنشأنا "المحرك" الذي يذهب للإنترنت، يجلب البيانات، ويتأكد من سلامتها قبل إعطائها للتطبيق

import 'package:dio/dio.dart';
import '../../products/models/product_model.dart';
import '../models/category_model.dart';
import '../../../core/network/dio_client.dart'; // تأكد من إنشاء هذا الملف
import '../../../core/errors/exceptions.dart'; // تأكد من إنشاء هذا الملف

class CategoryRepository {
  final Dio _dio = createDioClient(); // استخدام نسخة Dio الموحدة [cite: 42, 137]

  Future<List<CategoryModel>> fetchCategories() async {
    try {
      final response = await _dio.get('/products/categories'); // [cite: 77]

      if (response.statusCode == 200) {
        // تحويل القائمة المستلمة إلى قائمة من CategoryModel [cite: 42, 78]
        List<dynamic> data = response.data;
        return data.map((json) => CategoryModel.fromJson(json)).toList();
      } else {
        throw ServerException(statusCode: response.statusCode);
      }
    } on DioException catch (e) {
      // معالجة أخطاء Dio وتحويلها لأخطاء مخصصة [cite: 149, 153]
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw NetworkTimeoutException(); // [cite: 157]
      }
      throw NetworkException(); // [cite: 160]
    }
  }
  //وظيفة جلب المنتجات في الـ Repository
  //هذه الدالة لجلب منتجات فئة معينة:
  Future<List<ProductModel>> getProductsByCategory(String categoryName) async {
    try {
      final response = await _dio.get('/products/category/$categoryName');
      final List data = response.data['products'];
      return data.map((e) => ProductModel.fromJson(e)).toList();
    } catch (e) {
      throw ServerException();
    }
  }
}