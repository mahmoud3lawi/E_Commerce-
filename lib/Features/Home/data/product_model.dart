// تأكد من أن هذا الملف هو نفسه الذي يحتوي على ProductModel

class ProductModel {
  String title;
  int id;
  String price; // يجب أن يكون String حسب التعريف في الكلاس
  String rate; // يجب أن يكون String حسب التعريف في الكلاس
  String image;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.rate,
    required this.image,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    // 1. معالجة حقل الصورة (image): نستخدم أول رابط من قائمة 'images' أو 'thumbnail'
    String imageUrl = '';

    // الأفضل استخدام 'thumbnail' إذا كان متاحًا ليكون صورة مصغرة أسرع
    if (json.containsKey('thumbnail') && json['thumbnail'] is String) {
      imageUrl = json['thumbnail'];
    }
    // وإلا، نأخذ أول عنصر من قائمة 'images' إذا كانت موجودة وغير فارغة
    else if (json.containsKey('images') &&
        json['images'] is List &&
        (json['images'] as List).isNotEmpty) {
      imageUrl = json['images'][0].toString();
    }

    // 2. معالجة حقل التقييم (rating): القيمة هي double مباشرة
    final dynamic ratingValue = json['rating'];
    String rateString = (ratingValue is num)
        ? ratingValue.toStringAsFixed(2)
        : '0.00';

    // 3. معالجة حقل السعر (price): القيمة هي num (int/double) مباشرة
    final dynamic priceValue = json['price'];
    String priceString = (priceValue is num)
        ? priceValue.toStringAsFixed(2)
        : '0.00';

    return ProductModel(
      // ID يجب أن يكون Int
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id']?.toString() ?? '0') ?? 0,

      // بيانات المستخدم الأخرى
      title: json['title'] ?? '',
      price: priceString, // استخدام القيمة المحولة إلى String
      rate: rateString, // استخدام القيمة المحولة إلى String
      image: imageUrl, // استخدام رابط الصورة
    );
  }
}
