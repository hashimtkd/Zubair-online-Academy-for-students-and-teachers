import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/teacher_bloc.dart';
import 'update_hifz_screen.dart';
import 'student_profile_screen.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/theme/app_theme.dart';

class HifzManagementScreen extends StatelessWidget {
  const HifzManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double padding = ResponsiveHelper.getInternalPadding(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Hifz Management')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (value) {
                context.read<TeacherBloc>().add(SearchStudentsEvent(value));
              },
              decoration: InputDecoration(
                hintText: 'Search student...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<TeacherBloc, TeacherState>(
              builder: (context, state) {
                if (state.status == TeacherStatus.loading) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                final students = state.filteredStudents;
                
                if (students.isEmpty) {
                  return const Center(child: Text('No students found.'));
                }

                return ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: padding, vertical: 16),
                  itemCount: students.length,
                  itemBuilder: (context, index) {
                    final student = students[index];
                    final hifz = student.hifzProgress;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      child: ListTile(
                        onTap: () {
                           Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => StudentProfileScreen(student: student)),
                          );
                        },
                        leading: CircleAvatar(
                          backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                          child: Text(
                            student.name.isNotEmpty ? student.name[0] : '?',
                            style: const TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold),
                          ),
                        ),
                        title: Text(student.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('ID: ${student.admissionNo}'),
                            if (hifz != null)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  'Para ${hifz.currentPara}, Page ${hifz.currentPage}, Line ${hifz.currentLine}/15',
                                  style: const TextStyle(color: Colors.brown, fontWeight: FontWeight.bold, fontSize: 12),
                                ),
                              )
                            else
                              const Padding(
                                padding: EdgeInsets.only(top: 4),
                                child: Text('Hifz not started', style: TextStyle(color: Colors.grey, fontSize: 12)),
                              ),
                          ],
                        ),
                        trailing: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => UpdateHifzScreen(student: student)),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.brown,
                            foregroundColor: Colors.white,
                            minimumSize: const Size(70, 36),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text('Update'),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
