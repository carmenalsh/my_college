class ProjectInfo {
  final String formSupervisor;
  final String form1Date;
  final String form2Date;

  ProjectInfo({
    required this.formSupervisor,
    required this.form1Date,
    required this.form2Date,
  });

  factory ProjectInfo.fromJson(Map<String, dynamic> json) {
    return ProjectInfo(
      formSupervisor: json['form_supervisor'],
      form1Date: json['form1_date'],
      form2Date: json['form2_date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'form_supervisor': formSupervisor,
      'form1_date': form1Date,
      'form2_date': form2Date,
    };
  }
}
