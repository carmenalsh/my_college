class MainInfoModel {
  final String name;
  final String governorate;
  final String email;
  final String phoneNumber;
  final String birthDate;

  MainInfoModel({
    required this.name,
    required this.governorate,
    required this.email,
    required this.phoneNumber,
    required this.birthDate,
  });

  factory MainInfoModel.fromJson(Map<String, dynamic> json) {
    return MainInfoModel(
      name: json['name'],
      governorate: json['governorate'],
      email: json['email'],
      phoneNumber: json['phone_number'],
      birthDate: json['birth_date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'governorate': governorate,
      'email': email,
      'phone_number': phoneNumber,
      'birth_date': birthDate,
    };
  }
}