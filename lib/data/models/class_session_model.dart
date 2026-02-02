class ClassSessionModel {
  final String id;
  final String batchName;
  final DateTime startTime;
  final DateTime? endTime;
  final Duration? duration;

  ClassSessionModel({
    required this.id,
    required this.batchName,
    required this.startTime,
    this.endTime,
    this.duration,
  });

  ClassSessionModel copyWith({
    DateTime? endTime,
    Duration? duration,
  }) {
    return ClassSessionModel(
      id: id,
      batchName: batchName,
      startTime: startTime,
      endTime: endTime ?? this.endTime,
      duration: duration ?? this.duration,
    );
  }
}
