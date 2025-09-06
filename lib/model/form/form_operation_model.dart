class FormOperationModel {
  final String title;
  final String body;
  final int statusCode;

  FormOperationModel({
    required this.title,
    required this.body,
    required this.statusCode,
  });

  factory FormOperationModel.fromJson(Map<String, dynamic> json) {
    return FormOperationModel(
      title: json['title'] ?? "",
      body: json['body'] ?? "",
      statusCode: json['statusCode'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "body": body,
      "statusCode": statusCode,
    };
  }
}
