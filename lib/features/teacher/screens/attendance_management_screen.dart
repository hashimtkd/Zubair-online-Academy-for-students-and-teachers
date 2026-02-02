import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/teacher_bloc.dart';

class AttendanceManagementScreen extends StatefulWidget {
  const AttendanceManagementScreen({super.key});

  @override
  State<AttendanceManagementScreen> createState() => _AttendanceManagementScreenState();
}

class _AttendanceManagementScreenState extends State<AttendanceManagementScreen> {
  final Map<String, bool> _attendance = {};

  @override
  void initState() {
    super.initState();
    final students = context.read<TeacherBloc>().state.students;
    for (var student in students) {
      _attendance[student.admissionNo] = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TeacherBloc, TeacherState>(
      listener: (context, state) {
        if (state.status == TeacherStatus.success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Attendance saved successfully')),
          );
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Mark Attendance'),
          actions: [
            BlocBuilder<TeacherBloc, TeacherState>(
              builder: (context, state) {
                return TextButton(
                  onPressed: state.status == TeacherStatus.loading
                      ? null
                      : () {
                          context.read<TeacherBloc>().add(MarkAttendanceEvent(_attendance));
                        },
                  child: const Text('SAVE', style: TextStyle(fontWeight: FontWeight.bold)),
                );
              },
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Batch: Web Development A • Date: ${DateTime.now().toString().split(' ')[0]}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<TeacherBloc, TeacherState>(
                builder: (context, state) {
                  final students = state.students;
                  return ListView.builder(
                    itemCount: students.length,
                    itemBuilder: (context, index) {
                      final student = students[index];
                      return CheckboxListTile(
                        title: Text(student.name),
                        subtitle: Text(student.admissionNo),
                        value: _attendance[student.admissionNo],
                        onChanged: (val) {
                          setState(() => _attendance[student.admissionNo] = val!);
                        },
                        secondary: CircleAvatar(child: Text(student.name[0])),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
