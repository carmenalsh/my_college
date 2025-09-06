// head_model.dart
class HeadModel {
  final String? profileImage;
  final String welcome;
  final String registeredAt;
  final String role;
  final bool isInCommittee;
  final String status;

  const HeadModel({
    required this.profileImage,
    required this.welcome,
    required this.registeredAt,
    required this.role,
    required this.isInCommittee,
    required this.status,
  });

  factory HeadModel.fromJson(Map<String, dynamic> json) {
    return HeadModel(
      profileImage: json['profile_image'],
      welcome: json['welcome'],
      registeredAt: json['registered_at'],
      role: json['role'],
      isInCommittee: json['is_in_committee'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'profile_image': profileImage,
      'welcome': welcome,
      'registered_at': registeredAt,
      'role': role,
      'is_in_committee': isInCommittee,
      'status': status,
    };
  }

  /// copyWith لنسخ النموذج مع قيم جديدة
  HeadModel copyWith({
    String? profileImage,
    String? welcome,
    String? registeredAt,
    String? role,
    bool? isInCommittee,
    String? status,
  }) {
    return HeadModel(
      profileImage: profileImage ?? this.profileImage,
      welcome: welcome ?? this.welcome,
      registeredAt: registeredAt ?? this.registeredAt,
      role: role ?? this.role,
      isInCommittee: isInCommittee ?? this.isInCommittee,
      status: status ?? this.status,
    );
  }
}
