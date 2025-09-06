import 'package:my_college/model/groups/details/interview_form_model.dart';
import 'package:my_college/model/final%20interview/grade_info_model.dart';
import 'package:my_college/model/final%20interview/interview_information_model.dart';
import 'package:my_college/model/final%20interview/main_info_model.dart';
import 'package:my_college/model/final%20interview/project_info_model.dart';

class InterviewInfoModel {
  final InterviewInformation interviewInformation;
  final MainInfo main;
  final ProjectInfo project;
  final GradeInfo grade;
  final bool isSupervisor;
  final int statusCode;

  InterviewInfoModel({
    required this.interviewInformation,
    required this.main,
    required this.project,
    required this.grade,
    required this.isSupervisor,
    required this.statusCode,
  });

  factory InterviewInfoModel.fromJson(Map<String, dynamic> json) {
  final gradeData = json['grade'];

  GradeInfo parsedGrade;
  if (gradeData is Map<String, dynamic>) {
    parsedGrade = GradeInfo.fromJson(gradeData);
  } else {

    parsedGrade = GradeInfo(
      presentationGrade: 0,
      projectGrade: 0,
      totalGrade: 0,
      exceptions: [],
    );
  }

  return InterviewInfoModel(
    interviewInformation: InterviewInformation.fromJson(json['interview_information']),
    main: MainInfo.fromJson(json['main']),
    project: ProjectInfo.fromJson(json['project']),
    grade: parsedGrade,
    isSupervisor: json['is_Supervisor'] ?? false,
    statusCode: (json['statusCode'] as num?)?.toInt() ?? 0,
  );
}


  Map<String, dynamic> toJson() {
    return {
      'interview_information': interviewInformation.toJson(),
      'main': main.toJson(),
      'project': project.toJson(),
      'grade': grade.toJson(),
      'is_Supervisor': isSupervisor,
      'statusCode': statusCode,
    };
  }
}