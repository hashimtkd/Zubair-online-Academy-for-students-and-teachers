class NotificationModel {
  final String id;
  final String title;
  final String message;
  final DateTime dateTime;
  final bool isRead;
  final NotificationType type;

  NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.dateTime,
    this.isRead = false,
    required this.type,
  });
}

enum NotificationType { classAlert, feeInfo, admissionUpdate, general }
