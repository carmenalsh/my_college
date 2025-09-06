class NotificationListModel {
  final String id;
  final String title;
  final String body;
  final String date;

  NotificationListModel({
    required this.id,
    required this.title,
    required this.body,
    required this.date,
  });

  factory NotificationListModel.fromMap(Map<String, dynamic> json) {
    return NotificationListModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      date: json['date'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'date': date,
    };
  }

  /// لتحويل ليست JSON كاملة إلى List<NotificationModel>
  static List<NotificationListModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((e) => NotificationListModel.fromMap(e)).toList();
  }
}
