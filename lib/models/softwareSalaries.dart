class SoftwareSalaries {
  final String Company;
  final String companyScore;
  final String jobTitle;
  final String location;
  final String date;
  final double salary;

  SoftwareSalaries({
    required this.Company,
    required this.companyScore,
    required this.jobTitle,
    required this.location,
    required this.date,
    required this.salary,
  });

  factory SoftwareSalaries.fromCSV(List<dynamic> row) {
    return SoftwareSalaries(
      Company: row[0].toString(),
      companyScore: row[1].toString(),
      jobTitle: row[2].toString(),
      location: row[3].toString(),
      date: row[4].toString(),
      salary: double.parse(row[5].toString()),
    );
  }
}
