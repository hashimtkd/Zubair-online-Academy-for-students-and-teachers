import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/tracking_bloc.dart';
import 'package:intl/intl.dart';

class AttendanceHistoryScreen extends StatelessWidget {
  final String studentId;

  const AttendanceHistoryScreen({super.key, required this.studentId});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TrackingBloc>().add(LoadAttendanceHistoryEvent(studentId));
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Attendance History')),
        body: BlocBuilder<TrackingBloc, TrackingState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.attendance.isEmpty) {
              return const Center(child: Text('No attendance records found.'));
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.attendance.length,
              itemBuilder: (context, index) {
                final record = state.attendance[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: record.isPresent ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                      child: Icon(
                        record.isPresent ? Icons.check : Icons.close,
                        color: record.isPresent ? Colors.green : Colors.red,
                      ),
                    ),
                    title: Text(DateFormat('EEEE, MMM d, yyyy').format(record.date)),
                    subtitle: Text(record.isPresent ? 'Present' : 'Absent'),
                    trailing: Text(
                      record.isPresent ? 'ON TIME' : 'MISSED',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: record.isPresent ? Colors.green : Colors.red,
                      ),
                    ),
                  ),
                );
              },
            );
          },
      ),
    );
  }
}
