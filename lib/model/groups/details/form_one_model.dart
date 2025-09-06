class Form1 {
  final int formId;
  final String arabicTitle;
  final String creationDate;
  final String filledFormFilePath;

  Form1({
    required this.formId,
    required this.arabicTitle,
    required this.creationDate,
    required this.filledFormFilePath,
  });

  factory Form1.fromMap(Map<String, dynamic> json) {
    return Form1(
      formId: json['form_id'],
      arabicTitle: json['arabic_title'],
      creationDate: json['creation_date'],
      filledFormFilePath: json['filled_form_file_path'],
    );
  }
}