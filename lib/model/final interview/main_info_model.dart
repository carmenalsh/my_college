import 'package:my_college/model/groups/details/group_member_model.dart';

class MainInfo {
  final String groupName;
  final String projectTitle;
  final String leader;
  final String membersCount;
  final List<Member> members;

  MainInfo({
    required this.groupName,
    required this.projectTitle,
    required this.leader,
    required this.membersCount,
    required this.members,
  });

  factory MainInfo.fromJson(Map<String, dynamic> json) {
    return MainInfo(
      groupName: json['group_name'] ?? "",
      projectTitle: json['project_title'] ?? "",
      leader: json['leader'] ?? "",
      membersCount: json['members_count'] ?? "",
      members: (json['members'] as List).map((e) => Member.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'group_name': groupName,
      'project_title': projectTitle,
      'leader': leader,
      'members_count': membersCount,
      'members': members.map((e) => e.toJson()).toList(),
    };
  }
}