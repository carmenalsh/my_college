// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:my_college/model/home/announcements_models/announcements_item_model.dart';

class AnnouncementsModel {
  final AnnouncementsItemModel fileAnnouncements;
  final AnnouncementsItemModel imageAnnouncements;

  AnnouncementsModel({required this.fileAnnouncements, required this.imageAnnouncements});



  factory AnnouncementsModel.fromMap(Map<String, dynamic> map) {
    return AnnouncementsModel(
      fileAnnouncements: AnnouncementsItemModel.fromMap(map['fileAnnouncements'] as Map<String,dynamic>),
      imageAnnouncements: AnnouncementsItemModel.fromMap(map['imageAnnouncements'] as Map<String,dynamic>),
    );
  }


}
