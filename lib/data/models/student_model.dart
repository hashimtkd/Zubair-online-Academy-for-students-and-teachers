import 'hifz_model.dart';

class StudentModel {
  final String admissionNo;
  final String name;
  final String batch;
  final double attendance;
  final double feeDue;
  final String classTime;
  final String email;
  final double performance;
  final int coursesCompleted;
  final int totalCourses;
  final HifzProgressModel? hifzProgress; // Added Hifz Progress tracking
  final String? profileImageUrl;
  final String? aadhaarUrl;
  final String? birthCertificateUrl;

  StudentModel({
    required this.admissionNo,
    required this.name,
    required this.batch,
    required this.attendance,
    required this.feeDue,
    required this.classTime,
    required this.email,
    required this.performance,
    required this.coursesCompleted,
    required this.totalCourses,
    this.hifzProgress,
    this.profileImageUrl,
    this.aadhaarUrl,
    this.birthCertificateUrl,
  });

  factory StudentModel.fromMap(Map<String, dynamic> map) {
    return StudentModel(
      admissionNo: map['admissionNo'],
      name: map['name'],
      batch: map['batch'],
      attendance: map['attendance'],
      feeDue: map['feeDue'],
      classTime: map['classTime'],
      email: map['email'],
      performance: map['performance'] ?? 0.0,
      coursesCompleted: map['coursesCompleted'] ?? 0,
      totalCourses: map['totalCourses'] ?? 0,
      hifzProgress: map['hifzProgress'] != null ? HifzProgressModel.fromMap(map['hifzProgress']) : null,
      profileImageUrl: map['profileImageUrl'],
      aadhaarUrl: map['aadhaarUrl'],
      birthCertificateUrl: map['birthCertificateUrl'],
    );
  }

  StudentModel copyWith({
    String? name,
    String? batch,
    double? attendance,
    double? feeDue,
    String? classTime,
    String? email,
    double? performance,
    int? coursesCompleted,
    int? totalCourses,
    HifzProgressModel? hifzProgress,
    String? profileImageUrl,
    String? aadhaarUrl,
    String? birthCertificateUrl,
  }) {
    return StudentModel(
      admissionNo: admissionNo,
      name: name ?? this.name,
      batch: batch ?? this.batch,
      attendance: attendance ?? this.attendance,
      feeDue: feeDue ?? this.feeDue,
      classTime: classTime ?? this.classTime,
      email: email ?? this.email,
      performance: performance ?? this.performance,
      coursesCompleted: coursesCompleted ?? this.coursesCompleted,
      totalCourses: totalCourses ?? this.totalCourses,
      hifzProgress: hifzProgress ?? this.hifzProgress,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      aadhaarUrl: aadhaarUrl ?? this.aadhaarUrl,
      birthCertificateUrl: birthCertificateUrl ?? this.birthCertificateUrl,
    );
  }
}
