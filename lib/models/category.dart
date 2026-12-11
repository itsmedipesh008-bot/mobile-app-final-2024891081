/// One meal category from TheMealDB, for example "Seafood".
class Category {
  final String id;
  final String name;
  final String thumbnail; // image URL
  final String description;

  const Category({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.description,
  });

  /// Turns one JSON object from /categories.php into a Category.
  /// `?? ''` means: if the value is null, use an empty string instead.
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['idCategory'] ?? '',
      name: json['strCategory'] ?? '',
      thumbnail: json['strCategoryThumb'] ?? '',
      description: json['strCategoryDescription'] ?? '',
    );
  }
}
