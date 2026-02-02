import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/notification_bloc.dart';
import '../../../data/models/notification_model.dart';
import 'package:intl/intl.dart';

class NotificationCenterScreen extends StatelessWidget {
  const NotificationCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: BlocBuilder<NotificationBloc, NotificationState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.notifications.isEmpty) {
            return const Center(child: Text('No notifications yet.'));
          }
          return ListView.separated(
            itemCount: state.notifications.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final n = state.notifications[index];
              return ListTile(
                leading: _buildIcon(n.type),
                title: Text(n.title, style: TextStyle(fontWeight: n.isRead ? FontWeight.normal : FontWeight.bold)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(n.message),
                    const SizedBox(height: 4),
                    Text(DateFormat('MMM d, h:mm a').format(n.dateTime), style: const TextStyle(fontSize: 10, color: Colors.grey)),
                  ],
                ),
                tileColor: n.isRead ? null : Colors.indigo.withOpacity(0.05),
                onTap: () {
                  context.read<NotificationBloc>().add(MarkReadEvent(n.id));
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildIcon(NotificationType type) {
    switch (type) {
      case NotificationType.classAlert:
        return const CircleAvatar(backgroundColor: Colors.orange, child: Icon(Icons.class_outlined, color: Colors.white, size: 20));
      case NotificationType.feeInfo:
        return const CircleAvatar(backgroundColor: Colors.green, child: Icon(Icons.account_balance_wallet_outlined, color: Colors.white, size: 20));
      case NotificationType.admissionUpdate:
        return const CircleAvatar(backgroundColor: Colors.blue, child: Icon(Icons.person_add_outlined, color: Colors.white, size: 20));
      case NotificationType.general:
        return const CircleAvatar(backgroundColor: Colors.grey, child: Icon(Icons.info_outline, color: Colors.white, size: 20));
    }
  }
}
