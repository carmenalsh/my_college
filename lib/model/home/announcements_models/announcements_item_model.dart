// ignore_for_file: public_member_api_docs, sort_constructors_first

class AnnouncementsItemModel {
  int count;
 String administrativeCount;
  AnnouncementsItemModel({
    required this.administrativeCount,
    required this.count,
  });

  factory AnnouncementsItemModel.fromMap(Map<String, dynamic> map) {
    return AnnouncementsItemModel(
      count: map['count'] ,
      administrativeCount: map['administrativeCount'] as String,
    );
  }


}
