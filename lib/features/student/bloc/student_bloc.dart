import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/services/mock_data_service.dart';
import 'student_event.dart';
import 'student_state.dart';

export 'student_event.dart';
export 'student_state.dart';

class StudentBloc extends Bloc<StudentEvent, StudentState> {
  StudentBloc() : super(const StudentState()) {
    on<LoadStudentDashboardEvent>(_onLoadDashboard);
  }

  void _onLoadDashboard(LoadStudentDashboardEvent event, Emitter<StudentState> emit) async {
    emit(state.copyWith(status: StudentStatus.loading));
    await Future.delayed(const Duration(milliseconds: 500));
    final student = MockDataService.students.firstWhere((s) => s.admissionNo == event.admissionNo);
    emit(state.copyWith(status: StudentStatus.loaded, student: student));
  }
}
