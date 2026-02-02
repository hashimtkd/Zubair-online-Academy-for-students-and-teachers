import 'package:equatable/equatable.dart';

abstract class StudentEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadStudentDashboardEvent extends StudentEvent {
  final String admissionNo;
  LoadStudentDashboardEvent(this.admissionNo);
  @override
  List<Object?> get props => [admissionNo];
}
