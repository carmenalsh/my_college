class FavoritsItemModel {
  final int id;
  final String title;
  final String createdAt;
  final String attachmentPath;

  FavoritsItemModel({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.attachmentPath,
  });

  factory FavoritsItemModel.fromJson(Map<String, dynamic> json) {
    return FavoritsItemModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      createdAt: json['created_at'] ?? '',
      attachmentPath: json['attachment_path'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'created_at': createdAt,
      'attachment_path': attachmentPath,
    };
  }
}