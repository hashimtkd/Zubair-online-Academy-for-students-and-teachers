import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/teacher_bloc.dart';
import '../../../data/models/student_model.dart';
import 'edit_student_screen.dart';
import 'update_hifz_screen.dart';
import '../../tracking/screens/attendance_history_screen.dart';

class StudentProfileScreen extends StatelessWidget {
  final StudentModel student;

  const StudentProfileScreen({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Profile')),
      body: BlocBuilder<TeacherBloc, TeacherState>(
        builder: (context, state) {
          // Find the latest student data from the state robustly
          final matchingStudents = state.students.where((s) => s.admissionNo == student.admissionNo);
          final currentStudent = matchingStudents.isNotEmpty ? matchingStudents.first : student;

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Center(
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      child: Icon(Icons.person, size: 50),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      currentStudent.name,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Admission No: ${currentStudent.admissionNo}',
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              _buildInfoCard(
                context,
                title: 'Attendance Details',
                children: [
                  _buildInfoRow('Current Attendance', '${(currentStudent.attendance * 100).toStringAsFixed(0)}%'),
                  _buildInfoRow('Total Classes', '45'),
                  _buildInfoRow('Classes Present', '38'),
                ],
              ),
              const SizedBox(height: 16),
              _buildInfoCard(
                context,
                title: 'Fee Details',
                children: [
                  _buildInfoRow('Total Fee', '\$500'),
                  _buildInfoRow('Paid Amount', '\$${500 - currentStudent.feeDue.toDouble()}'),
                  _buildInfoRow('Due Amount', '\$${currentStudent.feeDue}', color: currentStudent.feeDue > 0 ? Colors.red : Colors.green),
                ],
              ),
              const SizedBox(height: 16),
              if (currentStudent.hifzProgress != null)
                _buildInfoCard(
                  context,
                  title: 'Hifz Progress (15 Lines)',
                  children: [
                    _buildInfoRow('Current Para', 'Para ${currentStudent.hifzProgress!.currentPara}'),
                    _buildInfoRow('Current Surah', currentStudent.hifzProgress!.currentSurah),
                    _buildInfoRow('Page Number', 'Page ${currentStudent.hifzProgress!.currentPage}'),
                    _buildInfoRow('Current Line', 'Line ${currentStudent.hifzProgress!.currentLine} / 15'),
                    const Divider(),
                    _buildInfoRow('Sabaq', currentStudent.hifzProgress!.sabaq),
                    _buildInfoRow('Sabqi', currentStudent.hifzProgress!.sabqi),
                    _buildInfoRow('Manzil', currentStudent.hifzProgress!.manzil),
                  ],
                ),
              const SizedBox(height: 16),
              _buildInfoCard(
                context,
                title: 'Documents',
                children: [
                  _buildInfoRow('Aadhaar Card', currentStudent.aadhaarUrl ?? 'Not Provided', color: currentStudent.aadhaarUrl != null ? Colors.green : Colors.red),
                  _buildInfoRow('Birth Certificate', currentStudent.birthCertificateUrl ?? 'Not Provided', color: currentStudent.birthCertificateUrl != null ? Colors.green : Colors.red),
                ],
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => EditStudentScreen(student: currentStudent)),
                        );
                      },
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Edit Details'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => UpdateHifzScreen(student: currentStudent)),
                        );
                      },
                      icon: const Icon(Icons.auto_stories_rounded),
                      label: const Text('Update Hifz'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.brown,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => AttendanceHistoryScreen(studentId: currentStudent.admissionNo)),
                    );
                  },
                  icon: const Icon(Icons.fact_check_rounded),
                  label: const Text('Attendance Tracker'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, {required String title, required List<Widget> children}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Divider(),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: TextStyle(fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }
}
