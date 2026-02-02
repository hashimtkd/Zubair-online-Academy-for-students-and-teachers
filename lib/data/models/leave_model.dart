class LeaveRequestModel {
  final String id;
  final String userId;
  final String userName;
  final DateTime startDate;
  final DateTime endDate;
  final String reason;
  final LeaveStatus status;
  final DateTime submittedAt;

  LeaveRequestModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.startDate,
    required this.endDate,
    required this.reason,
    this.status = LeaveStatus.pending,
    required this.submittedAt,
  });
}

enum LeaveStatus { pending, approved, rejected }
