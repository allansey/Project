// models/program.dart
class KnustProgram {
  final String college;
  final List<Faculty> faculties;

  KnustProgram({required this.college, required this.faculties});
}

class Faculty {
  final String name;
  final List<Department> departments;

  Faculty({required this.name, required this.departments});
}

class Department {
  final String name;
  final String code;
  final int? cutOff;
  final String entryRequirements;
  final List<String> sampleCourses;
  final String college;
  final String faculty;
  final int? years;
  final double tuition;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Department &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          college == other.college;

  @override
  int get hashCode => name.hashCode ^ college.hashCode;

  Department({
    required this.name,
    required this.code,
    this.cutOff,
    required this.entryRequirements,
    required this.sampleCourses,
    required this.college,
    required this.faculty,
    this.years,
    required this.tuition,
  });
}
