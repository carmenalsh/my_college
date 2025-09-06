class ExceptionMember {
  final int id;
  final String name;

  ExceptionMember({
    required this.id,
    required this.name,
  });

  factory ExceptionMember.fromJson(Map<String, dynamic> json) {
    return ExceptionMember(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}