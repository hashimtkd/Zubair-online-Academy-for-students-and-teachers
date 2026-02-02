import 'package:equatable/equatable.dart';
import '../../../data/models/student_model.dart';

abstract class TeacherEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadStudentsEvent extends TeacherEvent {}

class SearchStudentsEvent extends TeacherEvent {
  final String query;
  SearchStudentsEvent(this.query);
  @override
  List<Object?> get props => [query];
}

class MarkAttendanceEvent extends TeacherEvent {
  final Map<String, bool> attendance;
  MarkAttendanceEvent(this.attendance);
  @override
  List<Object?> get props => [attendance];
}

class AddStudentEvent extends TeacherEvent {
  final StudentModel student;
  AddStudentEvent(this.student);
  @override
  List<Object?> get props => [student];
}

class UpdateStudentEvent extends TeacherEvent {
  final StudentModel student;
  UpdateStudentEvent(this.student);
  @override
  List<Object?> get props => [student];
}

class DeleteStudentEvent extends TeacherEvent {
  final String admissionNo;
  DeleteStudentEvent(this.admissionNo);
  @override
  List<Object?> get props => [admissionNo];
}
