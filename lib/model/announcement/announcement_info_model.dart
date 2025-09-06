class AnnouncementInfoModel {
  final int id;
  final String title;
  final String type;
  final String createdAt;

  AnnouncementInfoModel({
    required this.id,
    required this.title,
    required this.type,
    required this.createdAt,
  });

  factory AnnouncementInfoModel.fromJson(Map<String, dynamic> json) {
    return AnnouncementInfoModel(
      id: json['id'],
      title: json['title'],
      type: json['type'],
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'created_at': createdAt,
    };
  }
}