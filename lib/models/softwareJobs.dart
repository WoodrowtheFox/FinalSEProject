import 'csvReader.dart';

class SoftwareJobs {
  final String jobTitle; //job_title,country,experience_level,education_level,year,salary,ai_risk_score,primary_skill,skill_demand_score,job_openings,job_survival_class,salary_bucket,ai_risk_category
  final String country;
  final String experienceLevel;
  final String educationLevel;
  final int year;
  final double salary;
  final double aiRiskScore;
  final String primarySkill;
  final int skillDemandScore;
  final int jobOpenings;
  final int jobSurvivalClass;
  final String salaryBucket;
  final String aiRiskCategory;

  SoftwareJobs({
    required this.jobTitle,
    required this.country,
    required this.experienceLevel,
    required this.educationLevel,
    required this.year,
    required this.salary,
    required this.aiRiskScore,
    required this.primarySkill,
    required this.skillDemandScore,
    required this.jobOpenings,
    required this.jobSurvivalClass,
    required this.salaryBucket,
    required this.aiRiskCategory,
  });

  factory SoftwareJobs.fromCSV(List<dynamic> row) {
    return SoftwareJobs(
      jobTitle: row[0].toString(),
      country: row[1].toString(),
      experienceLevel: row[2].toString(),
      educationLevel: row[3].toString(),
      year: int.parse(row[4].toString()),
      salary: double.parse(row[5].toString()),
      aiRiskScore: double.parse(row[6].toString()),
      primarySkill: row[7].toString(),
      skillDemandScore: int.parse(row[8].toString()),
      jobOpenings: int.parse(row[9].toString()),
      jobSurvivalClass: int.parse(row[10].toString()),
      salaryBucket: row[11].toString(),
      aiRiskCategory: row[12].toString(),
    );
  }
}
