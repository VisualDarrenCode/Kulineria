/// [Note] merepresentasikan model data catatan pribadi lokal
/// yang terikat pada suatu item kuliner tertentu ([culinaryId]).
class Note {
  const Note({
    required this.id,
    required this.culinaryId,
    required this.text,
    required this.createdAt,
    required this.updatedAt,
  });

  /// ID unik untuk catatan.
  final String id;

  /// ID kuliner yang diasosiasikan dengan catatan ini.
  final String culinaryId;

  /// Isi teks catatan pribadi.
  final String text;

  /// Waktu saat catatan pertama kali dibuat.
  final DateTime createdAt;

  /// Waktu saat catatan terakhir diperbarui.
  final DateTime updatedAt;

  /// Membuat salinan objek [Note] dengan pembaruan pada properti opsional.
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

  /// Membuat objek [Note] dari format JSON (untuk local storage).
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

  /// Mengubah objek [Note] ke format JSON untuk disimpan di penyimpanan lokal.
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
