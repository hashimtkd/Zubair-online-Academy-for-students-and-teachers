import 'student_model.dart';

class BatchModel {
  final String id;
  final String name;
  final String schedule;
  final List<StudentModel> students;

  BatchModel({
    required this.id,
    required this.name,
    required this.schedule,
    required this.students,
  });
}
