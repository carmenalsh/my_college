class UpdateProfileRequest {
  final String phoneNumber;
  final String birthDate;
  final String governorate;

  UpdateProfileRequest({
    required this.phoneNumber,
    required this.birthDate,
    required this.governorate,
  });

  Map<String, dynamic> toJson() {
    return {
      "phone_number": phoneNumber,
      "birth_date": birthDate,
      "governorate": governorate,
    };
  }
}
