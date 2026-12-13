/// Read-only culinary catalog item loaded from bundled JSON seed data.
class Culinary {
  const Culinary({
    required this.id,
    required this.name,
    required this.image,
    required this.region,
    required this.province,
    required this.island,
    required this.category,
    required this.description,
    required this.mainIngredients,
    required this.characteristics,
    required this.rating,
    required this.reviewCount,
    required this.isFeatured,
  });

  final String id;
  final String name;
  final String image;
  final String region;
  final String province;
  final String island;
  final String category;
  final String description;
  final List<String> mainIngredients;
  final List<String> characteristics;
  final double rating;
  final int reviewCount;
  final bool isFeatured;

  String get fullOrigin => '$region, $province';

  factory Culinary.fromJson(Map<String, dynamic> json) {
    return Culinary(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      image: json['image'] as String? ?? '',
      region: json['region'] as String? ?? '',
      province: json['province'] as String? ?? '',
      island: json['island'] as String? ?? '',
      category: json['category'] as String? ?? '',
      description: json['description'] as String? ?? '',
      mainIngredients: (json['mainIngredients'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      characteristics: (json['characteristics'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: (json['reviewCount'] as num?)?.toInt() ?? 0,
      isFeatured: json['isFeatured'] as bool? ?? false,
    );
  }
}
