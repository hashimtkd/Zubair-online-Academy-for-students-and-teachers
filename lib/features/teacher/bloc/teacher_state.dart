import 'package:equatable/equatable.dart';
import '../../../data/models/student_model.dart';

enum TeacherStatus { initial, loading, loaded, success, error }

class TeacherState extends Equatable {
  final TeacherStatus status;
  final List<StudentModel> students;
  final List<StudentModel> filteredStudents;
  final String? error;

  const TeacherState({
    this.status = TeacherStatus.initial,
    this.students = const [],
    this.filteredStudents = const [],
    this.error,
  });

  TeacherState copyWith({
    TeacherStatus? status,
    List<StudentModel>? students,
    List<StudentModel>? filteredStudents,
    String? error,
  }) {
    return TeacherState(
      status: status ?? this.status,
      students: students ?? this.students,
      filteredStudents: filteredStudents ?? this.filteredStudents,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [status, students, filteredStudents, error];
}
