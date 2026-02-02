import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/student_model.dart';
import '../../../data/services/mock_data_service.dart';
import 'teacher_event.dart';
import 'teacher_state.dart';

export 'teacher_event.dart';
export 'teacher_state.dart';

class TeacherBloc extends Bloc<TeacherEvent, TeacherState> {
  TeacherBloc() : super(const TeacherState()) {
    on<LoadStudentsEvent>(_onLoadStudents);
    on<SearchStudentsEvent>(_onSearchStudents);
    on<MarkAttendanceEvent>(_onMarkAttendance);
    on<AddStudentEvent>(_onAddStudent);
    on<UpdateStudentEvent>(_onUpdateStudent);
    on<DeleteStudentEvent>(_onDeleteStudent);
  }

  void _onLoadStudents(LoadStudentsEvent event, Emitter<TeacherState> emit) async {
    emit(state.copyWith(status: TeacherStatus.loading));
    await Future.delayed(const Duration(milliseconds: 500));
    final students = MockDataService.students;
    emit(state.copyWith(
      status: TeacherStatus.loaded,
      students: students,
      filteredStudents: students,
    ));
  }

  void _onSearchStudents(SearchStudentsEvent event, Emitter<TeacherState> emit) {
    final filtered = state.students.where((s) =>
        s.name.toLowerCase().contains(event.query.toLowerCase()) ||
        s.admissionNo.toLowerCase().contains(event.query.toLowerCase())).toList();
    emit(state.copyWith(filteredStudents: filtered));
  }

  void _onMarkAttendance(MarkAttendanceEvent event, Emitter<TeacherState> emit) async {
    emit(state.copyWith(status: TeacherStatus.loading));
    await Future.delayed(const Duration(milliseconds: 800));
    emit(state.copyWith(status: TeacherStatus.success));
    
    // Reset status
    await Future.delayed(const Duration(milliseconds: 100));
    emit(state.copyWith(status: TeacherStatus.loaded));
  }

  void _onAddStudent(AddStudentEvent event, Emitter<TeacherState> emit) async {
    emit(state.copyWith(status: TeacherStatus.loading));
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Persist to MockDataService
    MockDataService.students.add(event.student);
    
    final updated = List<StudentModel>.from(MockDataService.students);
    emit(state.copyWith(
      status: TeacherStatus.success, 
      students: updated, 
      filteredStudents: updated
    ));
    
    // Reset status after success so listeners don't trigger repeatedly if screen stays open
    await Future.delayed(const Duration(milliseconds: 100));
    emit(state.copyWith(status: TeacherStatus.loaded));
  }

  void _onUpdateStudent(UpdateStudentEvent event, Emitter<TeacherState> emit) async {
    emit(state.copyWith(status: TeacherStatus.loading));
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Persist to MockDataService
    final index = MockDataService.students.indexWhere((s) => s.admissionNo == event.student.admissionNo);
    if (index != -1) {
      MockDataService.students[index] = event.student;
    }
    
    final updated = List<StudentModel>.from(MockDataService.students);
    emit(state.copyWith(
      status: TeacherStatus.success, 
      students: updated, 
      filteredStudents: updated
    ));
    
    await Future.delayed(const Duration(milliseconds: 100));
    emit(state.copyWith(status: TeacherStatus.loaded));
  }

  void _onDeleteStudent(DeleteStudentEvent event, Emitter<TeacherState> emit) async {
    emit(state.copyWith(status: TeacherStatus.loading));
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Persist to MockDataService
    MockDataService.students.removeWhere((s) => s.admissionNo == event.admissionNo);
    
    final updated = List<StudentModel>.from(MockDataService.students);
    emit(state.copyWith(
      status: TeacherStatus.success, 
      students: updated, 
      filteredStudents: updated
    ));
    
    await Future.delayed(const Duration(milliseconds: 100));
    emit(state.copyWith(status: TeacherStatus.loaded));
  }
}
