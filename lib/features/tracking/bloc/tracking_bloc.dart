import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/attendance_model.dart';
import '../../../data/models/fee_payment_model.dart';
import '../../../data/services/mock_data_service.dart';

// Events
abstract class TrackingEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadAttendanceHistoryEvent extends TrackingEvent {
  final String studentId;
  LoadAttendanceHistoryEvent(this.studentId);
  @override
  List<Object?> get props => [studentId];
}

class LoadFeeHistoryEvent extends TrackingEvent {
  final String studentId;
  LoadFeeHistoryEvent(this.studentId);
  @override
  List<Object?> get props => [studentId];
}

class RecordPaymentEvent extends TrackingEvent {
  final FeePaymentModel payment;
  RecordPaymentEvent(this.payment);
  @override
  List<Object?> get props => [payment];
}

// State
class TrackingState extends Equatable {
  final List<AttendanceRecordModel> attendance;
  final List<FeePaymentModel> payments;
  final bool isLoading;

  const TrackingState({
    this.attendance = const [],
    this.payments = const [],
    this.isLoading = false,
  });

  @override
  List<Object?> get props => [attendance, payments, isLoading];
}

// BLoC
class TrackingBloc extends Bloc<TrackingEvent, TrackingState> {
  TrackingBloc() : super(const TrackingState()) {
    on<LoadAttendanceHistoryEvent>(_onLoadAttendance);
    on<LoadFeeHistoryEvent>(_onLoadFees);
    on<RecordPaymentEvent>(_onRecordPayment);
  }

  void _onLoadAttendance(LoadAttendanceHistoryEvent event, Emitter<TrackingState> emit) async {
    emit(const TrackingState(isLoading: true));
    await Future.delayed(const Duration(milliseconds: 500));
    final history = MockDataService.attendanceHistory.where((r) => r.studentId == event.studentId).toList();
    emit(TrackingState(attendance: history, isLoading: false));
  }

  void _onLoadFees(LoadFeeHistoryEvent event, Emitter<TrackingState> emit) async {
    emit(const TrackingState(isLoading: true));
    await Future.delayed(const Duration(milliseconds: 500));
    final history = MockDataService.feePayments.where((p) => p.studentId == event.studentId).toList();
    emit(TrackingState(payments: history, isLoading: false));
  }

  void _onRecordPayment(RecordPaymentEvent event, Emitter<TrackingState> emit) async {
    emit(const TrackingState(isLoading: true));
    await Future.delayed(const Duration(milliseconds: 800));
    final updated = List<FeePaymentModel>.from(state.payments)..add(event.payment);
    emit(TrackingState(payments: updated, isLoading: false));
  }
}
