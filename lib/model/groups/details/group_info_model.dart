import 'package:my_college/model/groups/details/group_member_model.dart';

class GroupInformation {
  final String groupName;
  final String? leader;
  final String membersCount;
  final List<Member> members;

  GroupInformation({
    required this.groupName,
    required this.leader,
    required this.membersCount,
    required this.members,
  });

  factory GroupInformation.fromMap(Map<String, dynamic> json) {
    return GroupInformation(
      groupName: json['group_name'],
      leader: json['leader'] ?? "",

      membersCount: json['members_count'],
      members:
          (json['members'] as List).map((e) => Member.fromJson(e)).toList(),
    );
  }
}
