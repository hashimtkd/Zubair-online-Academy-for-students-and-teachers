import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/notification_model.dart';

// Events
abstract class NotificationEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadNotificationsEvent extends NotificationEvent {}

class MarkReadEvent extends NotificationEvent {
  final String notificationId;
  MarkReadEvent(this.notificationId);
  @override
  List<Object?> get props => [notificationId];
}

// State
class NotificationState extends Equatable {
  final List<NotificationModel> notifications;
  final bool isLoading;

  const NotificationState({
    this.notifications = const [],
    this.isLoading = false,
  });

  @override
  List<Object?> get props => [notifications, isLoading];
}

// BLoC
class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  NotificationBloc() : super(const NotificationState()) {
    on<LoadNotificationsEvent>(_onLoad);
    on<MarkReadEvent>(_onMarkRead);
  }

  void _onLoad(LoadNotificationsEvent event, Emitter<NotificationState> emit) async {
    emit(const NotificationState(isLoading: true));
    await Future.delayed(const Duration(milliseconds: 500));
    // Simulated data
    final list = [
      NotificationModel(
        id: '1',
        title: 'Class Reminder',
        message: 'Your Web Dev class starts in 15 minutes.',
        dateTime: DateTime.now(),
        type: NotificationType.classAlert,
      ),
      NotificationModel(
        id: '2',
        title: 'Fee Due',
        message: 'Please clear your pending fee of \$50.',
        dateTime: DateTime.now().subtract(const Duration(days: 1)),
        type: NotificationType.feeInfo,
      ),
    ];
    emit(NotificationState(notifications: list, isLoading: false));
  }

  void _onMarkRead(MarkReadEvent event, Emitter<NotificationState> emit) {
    final updated = state.notifications.map((n) {
      if (n.id == event.notificationId) {
        return NotificationModel(
          id: n.id,
          title: n.title,
          message: n.message,
          dateTime: n.dateTime,
          type: n.type,
          isRead: true,
        );
      }
      return n;
    }).toList();
    emit(NotificationState(notifications: updated));
  }
}
