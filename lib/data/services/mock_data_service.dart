import '../models/student_model.dart';
import '../models/teacher_model.dart';
import '../models/batch_model.dart';
import '../models/recording_model.dart';
import '../models/chat_model.dart';
import '../models/attendance_model.dart';
import '../models/fee_payment_model.dart';
import '../models/hifz_model.dart';

class MockDataService {
  static final List<AttendanceRecordModel> attendanceHistory = [
    AttendanceRecordModel(id: '1', studentId: 'STUD001', studentName: 'Ahmed Khan', date: DateTime.now().subtract(const Duration(days: 1)), isPresent: true),
    AttendanceRecordModel(id: '2', studentId: 'STUD001', studentName: 'Ahmed Khan', date: DateTime.now().subtract(const Duration(days: 2)), isPresent: false),
    AttendanceRecordModel(id: '3', studentId: 'STUD001', studentName: 'Ahmed Khan', date: DateTime.now().subtract(const Duration(days: 3)), isPresent: true),
  ];

  static final List<FeePaymentModel> feePayments = [
    FeePaymentModel(id: '1', studentId: 'STUD001', amount: 150.0, date: DateTime.now().subtract(const Duration(days: 30)), paymentMethod: 'Card'),
    FeePaymentModel(id: '2', studentId: 'STUD001', amount: 150.0, date: DateTime.now().subtract(const Duration(days: 60)), paymentMethod: 'Cash'),
  ];

  static final List<RecordingModel> recordings = [
    RecordingModel(
      id: 'REC1',
      title: 'Introduction to Flutter Widgets',
      batch: 'Mobile App Dev B',
      date: DateTime.now().subtract(const Duration(days: 2)),
      duration: '45:30',
      thumbnailUrl: 'https://img.youtube.com/vi/iyFz-k6X8yI/0.jpg',
      videoUrl: '',
      youtubeUrl: 'https://www.youtube.com/watch?v=iyFz-k6X8yI',
    ),
    RecordingModel(
      id: 'REC2',
      title: 'Advanced State Management with BLoC',
      batch: 'Web Development A',
      date: DateTime.now().subtract(const Duration(days: 1)),
      duration: '01:12:00',
      thumbnailUrl: 'https://img.youtube.com/vi/T9vA4Zntf7I/0.jpg',
      videoUrl: '',
      youtubeUrl: 'https://www.youtube.com/watch?v=T9vA4Zntf7I',
    ),
  ];

  static final List<ChatMessageModel> chatHistory = [
    ChatMessageModel(id: '1', senderId: 'TEACH001', senderName: 'Sir Zubair', content: 'Welcome to the class!', timestamp: DateTime.now().subtract(const Duration(minutes: 10)), isTeacher: true),
    ChatMessageModel(id: '2', senderId: 'STUD001', senderName: 'Ahmed Khan', content: 'Hello Sir!', timestamp: DateTime.now().subtract(const Duration(minutes: 8))),
  ];

  static final List<StudentModel> students = [
    StudentModel(
      admissionNo: 'STUD001',
      name: 'Ahmed Khan',
      batch: 'Web Development A',
      attendance: 0.85,
      feeDue: 0.0,
      classTime: '10:00 AM',
      email: 'ahmed@example.com',
      performance: 0.78,
      coursesCompleted: 4,
      totalCourses: 12,
      hifzProgress: HifzProgressModel(
        currentPara: 3,
        currentSurah: 'Al-Baqarah',
        currentPage: 45,
        currentLine: 12,
        sabaq: 'Half Page',
        sabqi: '2 Pages',
        manzil: 'Quarter Para',
        lastUpdated: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ),
    StudentModel(
      admissionNo: 'STUD002',
      name: 'Sara Ali',
      batch: 'Mobile App Dev B',
      attendance: 0.92,
      feeDue: 50.0,
      classTime: '02:00 PM',
      email: 'sara@example.com',
      performance: 0.88,
      coursesCompleted: 6,
      totalCourses: 12,
    ),
  ];

  static final TeacherModel teacher = TeacherModel(
    id: 'TCH001',
    name: 'Sir Zubair',
    batches: ['Web Development A', 'Mobile App Dev B'],
    email: 'zubair@academy.com',
  );

  static final List<BatchModel> batches = [
    BatchModel(
      id: 'BATCH1',
      name: 'Web Development A',
      schedule: 'Mon, Wed, Fri - 10:00 AM',
      students: [students[0]],
    ),
    BatchModel(
      id: 'BATCH2',
      name: 'Mobile App Dev B',
      schedule: 'Tue, Thu, Sat - 02:00 PM',
      students: [students[1]],
    ),
  ];
}
