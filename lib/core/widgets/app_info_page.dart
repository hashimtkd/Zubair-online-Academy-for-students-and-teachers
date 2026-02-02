import 'package:flutter/material.dart';

class AppInfoPage extends StatelessWidget {
  const AppInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('App Information')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(Icons.school_rounded, size: 100, color: Colors.indigo),
            const SizedBox(height: 24),
            const Text(
              'Zubair Academy',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Version 1.0.0', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 32),
            const Text(
              'Zubair Academy is a premium cross-platform educational platform designed to streamline the learning experience for both teachers and students. Our focus is on providing a calm, low-cognitive load environment that fosters academic excellence.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 48),
            const Divider(),
            ListTile(
              title: const Text('Contact Support'),
              trailing: const Icon(Icons.mail_outline),
              onTap: () {},
            ),
            ListTile(
              title: const Text('Privacy Policy'),
              trailing: const Icon(Icons.privacy_tip_outlined),
              onTap: () {},
            ),
            ListTile(
              title: const Text('Terms of Service'),
              trailing: const Icon(Icons.description_outlined),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
