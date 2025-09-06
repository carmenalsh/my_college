class FormItem {
  final String start;
  final String end;
  final String remaining;

  FormItem({
    required this.start,
    required this.end,
    required this.remaining,
  });

  factory FormItem.fromJson(Map<String, dynamic> json) {
    return FormItem(
      start: json['start'],
      end: json['end'],
      remaining: json['remaining'],
    );
  }
}
