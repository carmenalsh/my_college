import 'package:my_college/model/groups/details/group_member_model.dart';

class GroupGrade {
  final int presentationGrade;
  final int projectGrade;
  final int totalGrade;
  final List<Member> memberWithGrade;

  GroupGrade({
    required this.presentationGrade,
    required this.projectGrade,
    required this.totalGrade,
    required this.memberWithGrade,
  });

  factory GroupGrade.fromMap(Map<String, dynamic> json) {
    return GroupGrade(
      presentationGrade: (json['presentation_grade'] as num).toInt(),
      projectGrade: (json['project_grade'] as num).toInt(),
      totalGrade: (json['total_grade'] as num).toInt(),
      memberWithGrade: (json['member_with_grade'] as List<dynamic>?)
              ?.map((e) => Member.fromJson(e))
              .toList() 
          ?? [],
    );
  }
}
