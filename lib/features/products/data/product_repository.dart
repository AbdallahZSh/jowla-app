//للتعامل مع الـ API
//ليقوم بـ "صيد" (Catch) أخطاء Dio وتحويلها.
import 'package:dio/dio.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/errors/exceptions.dart'; // استيراد الاستثناءات التي أنشأناها
import '../models/product_model.dart';

class ProductRepository {
  // استخدام نسخة Dio الموحدة من الـ Core
  final Dio _dio = createDioClient();

  Future<List<ProductModel>> getProductsByCategory(String slug) async {
    try {
      final response = await _dio.get('/products/category/$slug');

      final List data = response.data['products'];
      return data.map((json) => ProductModel.fromJson(json)).toList();

    } on DioException catch (e) {
      // هنا نقوم بتحويل أخطاء Dio إلى أخطائنا الخاصة كما طلب الـ Mentor
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.receiveTimeout:
          throw NetworkTimeoutException();
        case DioExceptionType.badResponse:
          throw ServerException(statusCode: e.response?.statusCode);
        default:
          throw NetworkException();
      }
    } catch (e) {
      // لأي خطأ برمجي آخر غير متوقع
      throw Exception("خطأ غير معروف: $e");
    }
  }
}