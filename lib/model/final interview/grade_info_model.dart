import 'package:my_college/model/final%20interview/exception_memder_model.dart';

class GradeInfo {
  final int presentationGrade;
  final int projectGrade;
  final int totalGrade;
  final List<ExceptionMember> exceptions;

  GradeInfo({
    required this.presentationGrade,
    required this.projectGrade,
    required this.totalGrade,
    required this.exceptions,
  });

  factory GradeInfo.fromJson(Map<String, dynamic> json) {
    return GradeInfo(
      presentationGrade: json['presentation_grade'],
      projectGrade: json['project_grade'],
      totalGrade: json['total_grade'],
      exceptions: (json['exceptions'] as List)
          .map((e) => ExceptionMember.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'presentation_grade': presentationGrade,
      'project_grade': projectGrade,
      'total_grade': totalGrade,
      'exceptions': exceptions.map((e) => e.toJson()).toList(),
    };
  }
}
