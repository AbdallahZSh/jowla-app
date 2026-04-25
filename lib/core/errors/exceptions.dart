// تعريف الاستثناءات كما هو مطلوب في التكليف
//هذا الملف يحدد أنواع المشاكل التي قد تحدث (مثل انقطاع الإنترنت أو تعطل السيرفر) ليتمكن التطبيق من عرض الرسالة المناسبة للمستخدم.
// استثناء خاص بمشاكل الشبكة (Timeout)
//----------------------------------------------------------
//رائع! الـ Mentor طلب صراحةً في التكليف أن نقوم بـ "تحويل" أخطاء مكتبة Dio إلى Exceptions مخصصة نحددها نحن، بحيث لا يتعامل الـ Bloc مع مكتبة Dio مباشرة، بل يتعامل مع أخطاء يفهمها (مثل: خطأ في الإنترنت، أو خطأ من السيرفر).

class NetworkTimeoutException implements Exception {
  final String message = "انتهت مهلة الاتصال. يرجى التحقق من الإنترنت.";
}

// استثناء خاص بأخطاء السيرفر (500 وما شابه)
class ServerException implements Exception {
  final int? statusCode;
  final String message = "حدث خطأ في السيرفر. حاول مرة أخرى لاحقاً.";
  ServerException({this.statusCode});
}

// استثناء عام لأي خطأ آخر
class NetworkException implements Exception {
  final String message = "حدث خطأ غير متوقع في الشبكة.";
}