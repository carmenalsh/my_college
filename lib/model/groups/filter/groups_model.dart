class GroupsModel {
   final int id;
  final String name;
  final String groupImage;
  final String numberOfMembers;
  final String? form1;
  final String? form2;

  GroupsModel({
    required this.id,
    required this.name,
    required this.groupImage,
    required this.numberOfMembers,
    this.form1,
    this.form2,
  });

  factory GroupsModel.fromMap(Map<String, dynamic> json) {
    return GroupsModel(
      id: json['id'],
      name: json['name'],
      groupImage: json['group_image'],
      numberOfMembers: json['number_of_members'],
      form1: json['form1'],
      form2: json['form2'],
    );
  }
}