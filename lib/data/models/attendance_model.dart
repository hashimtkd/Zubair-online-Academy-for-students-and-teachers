class AttendanceRecordModel {
  final String id;
  final String studentId;
  final String studentName;
  final DateTime date;
  final bool isPresent;

  AttendanceRecordModel({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.date,
    required this.isPresent,
  });
}
