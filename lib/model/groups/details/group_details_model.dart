import 'package:my_college/model/groups/details/form_one_model.dart';
import 'package:my_college/model/groups/details/group_grade_model.dart';
import 'package:my_college/model/groups/details/group_info_model.dart';
import 'package:my_college/model/groups/details/interview_form_model.dart';

class GroupDetailsModel {
  final GroupInformation groupInformation;
  final Form1? form1;
  final InterviewGroupInformation interviewInformation;
  final GroupGrade groupGrade;
  final int statusCode;

  GroupDetailsModel({
    required this.groupInformation,
    this.form1,
    required this.interviewInformation,
    required this.groupGrade,
    required this.statusCode,
  });
factory GroupDetailsModel.fromMap(Map<String, dynamic> json) {
  // form_1 ممكن تكون Map أو List
  final form1Data = json['form_1'];
  Form1? parsedForm1;
  if (form1Data == null) {
    parsedForm1 = null;
  } else if (form1Data is List) {
    if (form1Data.isNotEmpty && form1Data.first is Map) {
      parsedForm1 = Form1.fromMap(Map<String, dynamic>.from(form1Data.first));
    } else {
      parsedForm1 = null;
    }
  } else if (form1Data is Map) {
    parsedForm1 = Form1.fromMap(Map<String, dynamic>.from(form1Data));
  }

  // group_grade ممكن تكون Map أو [] 
  final groupGradeData = json['group_grade'];
  GroupGrade parsedGroupGrade;
  if (groupGradeData is Map) {
    parsedGroupGrade = GroupGrade.fromMap(
      Map<String, dynamic>.from(groupGradeData),
    );
  } else {
    parsedGroupGrade = GroupGrade(
      presentationGrade: 0,
      projectGrade: 0,
      totalGrade: 0,
      memberWithGrade: [],
    );
  }

  // interview_information ممكن تكون Map أو [] أو null
  final interviewData = json['interview_information'];
  InterviewGroupInformation parsedInterview;
  if (interviewData is Map) {
    parsedInterview =
        InterviewGroupInformation.fromMap(Map<String, dynamic>.from(interviewData));
  } else {
    parsedInterview = InterviewGroupInformation(
     
      day: '_',
      date: '_',
    ); // قيم افتراضية
  }

  return GroupDetailsModel(
    groupInformation: GroupInformation.fromMap(
      Map<String, dynamic>.from(json['group_information']),
    ),
    form1: parsedForm1,
    interviewInformation: parsedInterview,
    groupGrade: parsedGroupGrade,
    statusCode: (json['statusCode'] as num?)?.toInt() ?? 0,
  );
}



}