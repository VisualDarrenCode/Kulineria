/// Local personal note attached to a specific culinary item.
class Note {
  const Note({
    required this.id,
    required this.culinaryId,
    required this.text,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String culinaryId;
  final String text;
  final DateTime createdAt;
  final DateTime updatedAt;

  Note copyWith({
    String? id,
    String? culinaryId,
    String? text,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Note(
      id: id ?? this.id,
      culinaryId: culinaryId ?? this.culinaryId,
      text: text ?? this.text,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory Note.fromJson(Map<String, dynamic> json) {
    final created =
        DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now();
    return Note(
      id: json['id'] as String? ?? '',
      culinaryId: json['culinaryId'] as String? ?? '',
      text: json['text'] as String? ?? '',
      createdAt: created,
      updatedAt:
          DateTime.tryParse(json['updatedAt'] as String? ?? '') ?? created,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'culinaryId': culinaryId,
      'text': text,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
