import 'course.dart';

enum ApplicationStatus { submitted, inReview, interview, accepted, rejected }

class Application {
  final String id;
  final Course course;
  ApplicationStatus status;
  final DateTime dateApplied;

  Application({
    required this.id,
    required this.course,
    required this.status,
    required this.dateApplied,
  });

  factory Application.fromJson(Map<String, dynamic> json) {
    return Application(
      id: json['id'],
      course: Course.fromJson(json['course']),
      status: _parseStatus(json['status']),
      dateApplied: DateTime.parse(json['dateApplied']),
    );
  }

  static ApplicationStatus _parseStatus(String status) {
    switch (status) {
      case 'inReview':
        return ApplicationStatus.inReview;
      case 'interview':
        return ApplicationStatus.interview;
      case 'accepted':
        return ApplicationStatus.accepted;
      case 'rejected':
        return ApplicationStatus.rejected;
      default:
        return ApplicationStatus.submitted;
    }
  }
}
