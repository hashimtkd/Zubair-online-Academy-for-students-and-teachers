import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/theme_bloc.dart';
import 'app_info_page.dart';
import 'profile_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, state) {
          final isDarkMode = state.themeMode == ThemeMode.dark;
          
          return ListView(
            children: [
              _buildSectionHeader(context, 'Account'),
              ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: const Text('Profile Information'),
                subtitle: const Text('Manage your personal details'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ProfileScreen()),
                  );
                },
              ),
              _buildSectionHeader(context, 'Appearance'),
              SwitchListTile(
                title: const Text('Dark Mode'),
                subtitle: const Text('System appearance preferences'),
                secondary: const Icon(Icons.dark_mode_outlined),
                value: isDarkMode,
                onChanged: (val) {
                  context.read<ThemeBloc>().add(ToggleThemeEvent(val));
                },
              ),
              _buildSectionHeader(context, 'Accessibility'),
              SwitchListTile(
                title: const Text('Large Text'),
                subtitle: const Text('Increase font size for better readability'),
                secondary: const Icon(Icons.text_fields_rounded),
                value: state.useLargeText,
                onChanged: (val) {
                  context.read<ThemeBloc>().add(ToggleLargeTextEvent(val));
                },
              ),
              _buildSectionHeader(context, 'About'),
              ListTile(
                leading: const Icon(Icons.info_outline_rounded),
                title: const Text('App Info'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AppInfoPage()),
                  );
                },
              ),
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
                  },
                  style: TextButton.styleFrom(foregroundColor: Colors.red),
                  child: const Text('Sign Out'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: Theme.of(context).primaryColor,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
