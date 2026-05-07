//ماذا فعلنا الآن؟
//
// Model: جهزنا "القالب" الذي سيستقبل بيانات الفئات
class CategoryModel {
  final String slug;
  final String name;
  final String url;

  CategoryModel({
    required this.slug,
    required this.name,
    required this.url,
  });

  // تحويل JSON القادم من API إلى كائن CategoryModel [cite: 42, 81]
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      slug: json['slug'] ?? '',
      name: json['name'] ?? '',
      url: json['url'] ?? '',
    );
  }
}