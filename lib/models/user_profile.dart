/// Local user profile persisted on device.
class UserProfile {
  const UserProfile({
    required this.fullName,
    required this.email,
    required this.domicile,
  });

  final String fullName;
  final String email;
  final String domicile;

  String get firstName {
    final trimmed = fullName.trim();
    if (trimmed.isEmpty) return 'Teman';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  String get initials {
    final parts = fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'KU';
    if (parts.length == 1) {
      return parts.first
          .substring(0, parts.first.length >= 2 ? 2 : 1)
          .toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  UserProfile copyWith({String? fullName, String? email, String? domicile}) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      domicile: domicile ?? this.domicile,
    );
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      fullName: json['fullName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      domicile: json['domicile'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'fullName': fullName, 'email': email, 'domicile': domicile};
  }
}
