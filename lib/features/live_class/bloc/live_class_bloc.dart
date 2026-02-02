import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// Events
abstract class LiveClassEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class StartLiveSessionEvent extends LiveClassEvent {
  final String batchName;
  StartLiveSessionEvent(this.batchName);
}

class ToggleRecordingEvent extends LiveClassEvent {}

class EndLiveSessionEvent extends LiveClassEvent {}

class TimerTickEvent extends LiveClassEvent {
  final int durationSeconds;
  TimerTickEvent(this.durationSeconds);
}

// State
enum LiveClassStatus { initial, live, ended }

class LiveClassState extends Equatable {
  final LiveClassStatus status;
  final String? batchName;
  final bool isRecording;
  final int durationSeconds;
  final DateTime? startTime;

  const LiveClassState({
    this.status = LiveClassStatus.initial,
    this.batchName,
    this.isRecording = false,
    this.durationSeconds = 0,
    this.startTime,
  });

  String get formattedDuration {
    final minutes = (durationSeconds / 60).floor().toString().padLeft(2, '0');
    final seconds = (durationSeconds % 60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  LiveClassState copyWith({
    LiveClassStatus? status,
    String? batchName,
    bool? isRecording,
    int? durationSeconds,
    DateTime? startTime,
  }) {
    return LiveClassState(
      status: status ?? this.status,
      batchName: batchName ?? this.batchName,
      isRecording: isRecording ?? this.isRecording,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      startTime: startTime ?? this.startTime,
    );
  }

  @override
  List<Object?> get props => [status, batchName, isRecording, durationSeconds, startTime];
}

// BLoC
class LiveClassBloc extends Bloc<LiveClassEvent, LiveClassState> {
  Timer? _timer;

  LiveClassBloc() : super(const LiveClassState()) {
    on<StartLiveSessionEvent>(_onStartSession);
    on<ToggleRecordingEvent>(_onToggleRecording);
    on<EndLiveSessionEvent>(_onEndSession);
    on<TimerTickEvent>(_onTimerTick);
  }

  void _onStartSession(StartLiveSessionEvent event, Emitter<LiveClassState> emit) {
    emit(LiveClassState(
      status: LiveClassStatus.live,
      batchName: event.batchName,
      startTime: DateTime.now(),
    ));
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      add(TimerTickEvent(timer.tick));
    });
  }

  void _onToggleRecording(ToggleRecordingEvent event, Emitter<LiveClassState> emit) {
    emit(state.copyWith(isRecording: !state.isRecording));
  }

  void _onEndSession(EndLiveSessionEvent event, Emitter<LiveClassState> emit) {
    _timer?.cancel();
    emit(state.copyWith(status: LiveClassStatus.ended));
  }

  void _onTimerTick(TimerTickEvent event, Emitter<LiveClassState> emit) {
    if (state.status == LiveClassStatus.live) {
      emit(state.copyWith(durationSeconds: event.durationSeconds));
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
