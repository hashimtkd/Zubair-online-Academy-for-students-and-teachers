import 'package:equatable/equatable.dart';
import '../../../data/models/student_model.dart';

enum StudentStatus { initial, loading, loaded, error }

class StudentState extends Equatable {
  final StudentStatus status;
  final StudentModel? student;
  final String? error;

  const StudentState({
    this.status = StudentStatus.initial,
    this.student,
    this.error,
  });

  StudentState copyWith({
    StudentStatus? status,
    StudentModel? student,
    String? error,
  }) {
    return StudentState(
      status: status ?? this.status,
      student: student ?? this.student,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [status, student, error];
}
