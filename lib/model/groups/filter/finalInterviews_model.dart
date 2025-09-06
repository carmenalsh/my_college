class FinalinterviewsModel {
  final int id;
  final String name;
  final String groupImage;
  final String? totalGrade;
  final String interviewTime;
  final String interviewDate;
  final String? form1;
  final String? form2;

  FinalinterviewsModel(
      {required this.id,
      required this.name,
      required this.groupImage,
       this.totalGrade,
      required this.interviewTime,
      required this.interviewDate,
       this.form1,
       this.form2});
       factory FinalinterviewsModel.fromMap(Map<String, dynamic> json) {
    return FinalinterviewsModel(
      id: json['id'],
      name: json['name'],
      groupImage: json['group_image'],
      totalGrade: json['total_grade'],
      interviewDate: json['interview_date'],
      interviewTime: json['interview_time'],
      form1: json['form1'],
      form2: json['form2'],
    );
  }
}
