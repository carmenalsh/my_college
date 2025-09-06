class InsertGardeModel {
  final int id;
  final int presentationGrade;
  final int projectGrade;
  final int totalGrade;
  final List<int> excludedIds;

  InsertGardeModel({
    required this.id,
    required this.presentationGrade,
    required this.projectGrade,
    required this.totalGrade,
    required this.excludedIds,
  });

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "presentation_grade": presentationGrade,
      "project_grade": projectGrade,
      "total_grade": totalGrade,
      "excluded_ids": excludedIds,
    };
  }
}
