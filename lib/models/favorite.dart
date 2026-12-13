/// Local favorite entry linking a culinary ID to the timestamp saved.
class Favorite {
  const Favorite({required this.culinaryId, required this.createdAt});

  final String culinaryId;
  final DateTime createdAt;

  factory Favorite.fromJson(Map<String, dynamic> json) {
    return Favorite(
      culinaryId: json['culinaryId'] as String? ?? '',
      createdAt:
          DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'culinaryId': culinaryId, 'createdAt': createdAt.toIso8601String()};
  }
}
