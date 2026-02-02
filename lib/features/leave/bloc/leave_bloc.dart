import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/leave_model.dart';

// Events
abstract class LeaveEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SubmitLeaveEvent extends LeaveEvent {
  final LeaveRequestModel request;
  SubmitLeaveEvent(this.request);
  @override
  List<Object?> get props => [request];
}

class LoadLeavesEvent extends LeaveEvent {}

class ResetLeaveStatusEvent extends LeaveEvent {}

// State
enum LeaveBlocStatus { initial, loading, success, submitting, submissionSuccess, error }

class LeaveState extends Equatable {
  final List<LeaveRequestModel> leaves;
  final LeaveBlocStatus status;

  const LeaveState({
    this.leaves = const [],
    this.status = LeaveBlocStatus.initial,
  });

  LeaveState copyWith({
    List<LeaveRequestModel>? leaves,
    LeaveBlocStatus? status,
  }) {
    return LeaveState(
      leaves: leaves ?? this.leaves,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [leaves, status];
}

// BLoC
class LeaveBloc extends Bloc<LeaveEvent, LeaveState> {
  LeaveBloc() : super(const LeaveState()) {
    on<LoadLeavesEvent>(_onLoad);
    on<SubmitLeaveEvent>(_onSubmit);
    on<ResetLeaveStatusEvent>(_onReset);
  }

  void _onLoad(LoadLeavesEvent event, Emitter<LeaveState> emit) async {
    emit(const LeaveState(status: LeaveBlocStatus.loading));
    await Future.delayed(const Duration(milliseconds: 500));
    emit(const LeaveState(leaves: [], status: LeaveBlocStatus.success));
  }

  void _onSubmit(SubmitLeaveEvent event, Emitter<LeaveState> emit) async {
    emit(state.copyWith(status: LeaveBlocStatus.submitting));
    await Future.delayed(const Duration(seconds: 1));
    final updated = List<LeaveRequestModel>.from(state.leaves)..add(event.request);
    emit(LeaveState(leaves: updated, status: LeaveBlocStatus.submissionSuccess));
  }

  void _onReset(ResetLeaveStatusEvent event, Emitter<LeaveState> emit) {
    emit(state.copyWith(status: LeaveBlocStatus.success));
  }
}
