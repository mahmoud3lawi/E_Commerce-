class CategoryModel {
  final String slug;  
  final String name;
  final String image; 

  CategoryModel({
    required this.slug,
    required this.name,
    required this.image,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      slug: json['slug'] as String, 
      name: json['name'] as String,
      image: json['url'] as String, 
    );
  }
}