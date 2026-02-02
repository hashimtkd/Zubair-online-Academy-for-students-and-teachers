import 'package:flutter/material.dart';

class AlarmService {
  static void setAlarm(BuildContext context, String time, String batch) {
    // In a real app, this would use flutter_local_notifications at the scheduled time
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Alarm set for $batch at $time'),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(label: 'DISMISS', onPressed: () {}),
      ),
    );
  }

  static void simulateClassAlarm(BuildContext context, String batch) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.alarm, color: Colors.indigo),
            SizedBox(width: 8),
            Text('Class Starting!'),
          ],
        ),
        content: Text('Your class for $batch is starting now.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
