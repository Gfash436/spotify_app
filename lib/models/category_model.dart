class CategoryModel {
  final String name;
  final String imgeUrl;

  const CategoryModel({required this.name, required this.imgeUrl});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(name: json['name'], imgeUrl: json['imgeUrl']);
  }
}
