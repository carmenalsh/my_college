import 'dart:convert';

class UpdateGradeModel {
  int id;
  int presentationGrade;
  int projectGrade;
  int totalGrade; // ضيفه

  UpdateGradeModel({
    required this.id,
    required this.presentationGrade,
    required this.projectGrade,
    required this.totalGrade,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'group_id': id,
      'presentation_grade': presentationGrade,
      'project_grade': projectGrade,
      'total_grade': totalGrade,
    };
  }

  factory UpdateGradeModel.fromMap(Map<String, dynamic> map) {
    return UpdateGradeModel(
      id: map['group_id'] as int,
      presentationGrade: map['presentation_grade'] as int,
      projectGrade: map['project_grade'] as int,
      totalGrade: map['total_grade'] as int,
    );
  }

  String toJson() => json.encode(toMap());

  factory UpdateGradeModel.fromJson(String source) =>
      UpdateGradeModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
