class AICareers {
  final String jobTitle;
  final String experience;
  final String education;
  final double salary;

  AICareers({
    required this.jobTitle,
    required this.experience,
    required this.education,
    required this.salary,
  });

  factory AICareers.fromCSV(List<dynamic> row){
    return AICareers(
      jobTitle: row[0].toString(),
      experience: row[2].toString(),
      education: row[3].toString(),
      salary: double.parse(row[5].toString())
    );
  }
}