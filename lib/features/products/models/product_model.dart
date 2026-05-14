//هذا الموديل سيتعامل مع بيانات المنتج (الاسم، السعر، الصورة، الوصف).
class ProductModel {
  final int id;
  final String title;
  final String description;
  final double price;
  final String thumbnail;
  // أضف هذه المتغيرات هنا
  final double rating;
  final int stock;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnail,
    required this.rating, // أضفها في الـ Constructor
    required this.stock,  // أضفها في الـ Constructor
  });

  // تحديث الـ Factory لكي يقرأ القيم من الـ JSON
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      // نستخدم .toDouble() لضمان عدم حدوث خطأ إذا جاء الرقم صحيحاً من الـ API
      price: (json['price'] as num).toDouble(),
      thumbnail: json['thumbnail'],
      rating: (json['rating'] as num).toDouble(), // قراءة التقييم
      stock: json['stock'] as int,               // قراءة المخزون
    );
  }
}