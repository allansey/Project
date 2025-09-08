class Course {
  final String id;
  final String name;
  final String university;
  final String location;
  final String duration;
  final double tuition;
  final List<String> requirements;
  final List<String> modules;
  final double rating;
  final double employmentRate;
  final double avgSalary;

  Course({
    required this.id,
    required this.name,
    required this.university,
    required this.location,
    required this.duration,
    required this.tuition,
    required this.requirements,
    required this.modules,
    this.rating = 4.5,
    this.employmentRate = 85.0,
    this.avgSalary = 65000.0,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      name: json['name'],
      university: json['university'],
      location: json['location'],
      duration: json['duration'],
      tuition: json['tuition']?.toDouble() ?? 0.0,
      requirements: List<String>.from(json['requirements'] ?? []),
      modules: List<String>.from(json['modules'] ?? []),
      rating: json['rating']?.toDouble() ?? 4.5,
      employmentRate: json['employmentRate']?.toDouble() ?? 85.0,
      avgSalary: json['avgSalary']?.toDouble() ?? 65000.0,
    );
  }
}
