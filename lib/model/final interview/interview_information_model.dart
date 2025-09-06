class InterviewInformation {
  final String time;
  final String day;
  final String date;

  InterviewInformation({
    required this.time,
    required this.day,
    required this.date,
  });

  factory InterviewInformation.fromJson(Map<String, dynamic> json) {
    return InterviewInformation(
      time: json['time'],
      day: json['day'],
      date: json['date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'time': time,
      'day': day,
      'date': date,
    };
  }
}