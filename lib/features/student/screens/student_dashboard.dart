import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_theme.dart';
import '../bloc/student_bloc.dart';
import 'fee_status_screen.dart';
import 'recorded_classes_screen.dart';
import '../../live_class/screens/live_classroom_screen.dart';
import '../../notifications/screens/notification_center_screen.dart';
import '../../leave/screens/leave_apply_screen.dart';
import '../../tracking/screens/attendance_history_screen.dart';
import '../../chat/screens/chat_room_screen.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../data/models/student_model.dart';
import '../../../core/widgets/settings_screen.dart';
import 'hifz_tracker_screen.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  @override
  void initState() {
    super.initState();
    // Load student data once on initialization
    context.read<StudentBloc>().add(LoadStudentDashboardEvent('STUD001'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.chat_bubble_outline_rounded),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ChatRoomScreen(
                    batchName: 'Mobile App Dev B',
                    userName: 'Ahmed Khan',
                    userId: 'STUD001',
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationCenterScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<StudentBloc, StudentState>(
        builder: (context, state) {
          if (state.status == StudentStatus.loading || state.student == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final student = state.student!;
          final double padding = ResponsiveHelper.getInternalPadding(context);

          return ListView(
            padding: EdgeInsets.all(padding),
            children: [
              _buildProfileSection(context, student),
              const SizedBox(height: 32),
              if (ResponsiveHelper.isMobile(context))
                _buildMobileLayout(context, student)
              else
                _buildDesktopLayout(context, student),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context, StudentModel student) {
    return Column(
      children: [
        _buildStatusRow(context, student),
        const SizedBox(height: 32),
        _buildActionsGrid(context),
        const SizedBox(height: 32),
        _buildTodayClasses(context),
        const SizedBox(height: 32),
        _buildQuickLinks(context),
      ],
    );
  }

  Widget _buildDesktopLayout(BuildContext context, StudentModel student) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: Column(
            children: [
              _buildStatusColumn(context, student),
              const SizedBox(height: 32),
              _buildTodayClasses(context),
            ],
          ),
        ),
        const SizedBox(width: 32),
        Expanded(
          flex: 6,
          child: Column(
            children: [
              _buildActionsGrid(context),
              const SizedBox(height: 32),
              _buildQuickLinks(context),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusRow(BuildContext context, StudentModel student) {
    return Row(
      children: [
        Expanded(
          child: _buildStatusItem(
            context,
            title: 'Attendance',
            value: '${(student.attendance * 100).toStringAsFixed(0)}%',
            icon: Icons.person_pin_circle_rounded,
            color: Colors.teal,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AttendanceHistoryScreen(studentId: student.admissionNo)),
              );
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatusItem(
            context,
            title: 'Performance',
            value: '${(student.performance * 100).toStringAsFixed(0)}%',
            icon: Icons.trending_up_rounded,
            color: Colors.blue,
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Performance details coming soon!')),
              );
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatusItem(
            context,
            title: 'Fees Due',
            value: '\$${student.feeDue.toStringAsFixed(0)}',
            icon: Icons.account_balance_wallet_rounded,
            color: Colors.redAccent,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FeeStatusScreen()),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStatusColumn(BuildContext context, StudentModel student) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildStatusItem(
                context,
                title: 'Attendance',
                value: '${(student.attendance * 100).toStringAsFixed(0)}%',
                icon: Icons.person_pin_circle_rounded,
                color: Colors.teal,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => AttendanceHistoryScreen(studentId: student.admissionNo)),
                  );
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildStatusItem(
                context,
                title: 'Performance',
                value: '${(student.performance * 100).toStringAsFixed(0)}%',
                icon: Icons.trending_up_rounded,
                color: Colors.blue,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Performance details coming soon!')),
                  );
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildStatusItem(
          context,
          title: 'Fees Due',
          value: '\$${student.feeDue.toStringAsFixed(0)}',
          icon: Icons.account_balance_wallet_rounded,
          color: Colors.redAccent,
          width: double.infinity,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FeeStatusScreen()),
            );
          },
        ),
      ],
    );
  }

  Widget _buildActionsGrid(BuildContext context) {
    int crossAxisCount = ResponsiveHelper.isMobile(context) ? 2 : (ResponsiveHelper.isTablet(context) ? 3 : 4);
    final studentId = context.read<StudentBloc>().state.student?.admissionNo ?? 'STUD001';
    
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: crossAxisCount,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: ResponsiveHelper.getCardAspectRatio(context),
      children: [
        _buildActionItem(
          context,
          title: 'Join Live Class',
          icon: Icons.video_camera_front_rounded,
          color: Colors.redAccent,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const LiveClassroomScreen(
                  batchName: 'Web Development A',
                  isTeacher: false,
                ),
              ),
            );
          },
        ),
        _buildActionItem(
          context,
          title: 'Attendance Tracker',
          icon: Icons.fact_check_rounded,
          color: Colors.teal,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AttendanceHistoryScreen(studentId: studentId)),
            );
          },
        ),
        _buildActionItem(
          context,
          title: 'Course Tracker',
          icon: Icons.assignment_turned_in_rounded,
          color: Colors.indigo,
          onTap: () {
             Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const RecordedClassesScreen(),
              ),
            );
          },
        ),
        _buildActionItem(
          context,
          title: 'Recorded Classes',
          icon: Icons.video_library_rounded,
          color: Colors.blueAccent,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const RecordedClassesScreen(),
              ),
            );
          },
        ),
        _buildActionItem(
          context,
          title: 'Hifzul Quran',
          icon: Icons.auto_stories_rounded,
          color: Colors.brown,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HifzTrackerScreen()),
            );
          },
        ),
        _buildActionItem(
          context,
          title: 'Apply for Leave',
          icon: Icons.leave_bags_at_home_rounded,
          color: Colors.orange,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const LeaveApplyScreen(
                  userId: 'STUD001',
                  userName: 'Ahmed Khan',
                ),
              ),
            );
          },
        ),
        _buildActionItem(
          context,
          title: 'Fee Tracker',
          icon: Icons.account_balance_wallet_rounded,
          color: Colors.green,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FeeStatusScreen()),
            );
          },
        ),
      ],
    );
  }

  Widget _buildTodayClasses(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Today\'s Classes',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        _buildClassCard(
          context,
          subject: 'Web Development A',
          time: '10:00 AM',
          room: 'Online Room 1',
          status: 'Upcoming',
        ),
      ],
    );
  }

  Widget _buildQuickLinks(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Links',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        _buildQuickLink(context, 'View Curriculum', Icons.menu_book_rounded),
        _buildQuickLink(context, 'Payment History', Icons.history_rounded),
        _buildQuickLink(context, 'Support & Help', Icons.help_outline_rounded),
      ],
    );
  }

  Widget _buildProfileSection(BuildContext context, StudentModel student) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 35,
            backgroundColor: Colors.white24,
            child: Icon(Icons.person, color: Colors.white, size: 40),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'ID: ${student.admissionNo}',
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Level: Intermediate',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusItem(BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    double? width,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: width,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.withOpacity(0.1)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            Text(
              title,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClassCard(BuildContext context, {
    required String subject,
    required String time,
    required String room,
    required String status,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                subject,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Upcoming',
                  style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              const Icon(Icons.access_time, size: 16, color: Colors.grey),
              const SizedBox(width: 8),
              Text(time, style: const TextStyle(color: Colors.grey)),
              const SizedBox(width: 24),
              const Icon(Icons.location_on_outlined, size: 16, color: Colors.grey),
              const SizedBox(width: 8),
              Text(room, style: const TextStyle(color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Join Live Class'),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickLink(BuildContext context, String title, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primaryColor),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
      onTap: () {
        if (title == 'Payment History') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FeeStatusScreen()),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$title feature coming soon!')),
          );
        }
      },
    );
  }

  Widget _buildActionItem(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
