class InterviewGroupInformation {
  final String date;
  final String day;

  InterviewGroupInformation({required this.date, required this.day});

  factory InterviewGroupInformation.fromMap(Map<String, dynamic> json) {
    return InterviewGroupInformation(
      date: json['date'],
      day: json['day'],
    );
  }
}
