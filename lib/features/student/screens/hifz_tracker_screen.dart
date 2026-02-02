import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/student_bloc.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/hifz_model.dart';

class HifzTrackerScreen extends StatelessWidget {
  const HifzTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hifzul Quran Tracker')),
      body: BlocBuilder<StudentBloc, StudentState>(
        builder: (context, state) {
          if (state.student == null || state.student!.hifzProgress == null) {
            return const Center(child: Text('No Hifz data found.'));
          }

          final hifz = state.student!.hifzProgress!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(hifz),
                const SizedBox(height: 32),
                Text(
                  'Current Page Progress (15 Lines)',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _build15LinesVisual(hifz.currentLine),
                const SizedBox(height: 32),
                _buildDailyReport(hifz),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(HifzProgressModel hifz) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.primaryColor.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildMetric('Para', hifz.currentPara.toString()),
              _buildMetric('Page', hifz.currentPage.toString()),
              _buildMetric('Line', hifz.currentLine.toString()),
            ],
          ),
          const Divider(height: 32),
          Text(
            'Surah: ${hifz.currentSurah}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildMetric(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _build15LinesVisual(int currentLine) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5)),
        ],
      ),
      child: Column(
        children: List.generate(15, (index) {
          final isCompleted = index < currentLine;
          final isCurrent = index == currentLine - 1;

          return Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            height: 12,
            width: double.infinity,
            decoration: BoxDecoration(
              color: isCompleted ? Colors.green.withOpacity(0.2) : (isCurrent ? Colors.blue.withOpacity(0.2) : Colors.grey.withOpacity(0.1)),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: isCurrent ? Colors.blue : Colors.transparent),
            ),
            child: isCurrent ? const Center(child: Icon(Icons.star, size: 8, color: Colors.blue)) : null,
          );
        }),
      ),
    );
  }

  Widget _buildDailyReport(HifzProgressModel hifz) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Daily Lessons', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        const SizedBox(height: 16),
        _buildListTile('Sabaq (New)', hifz.sabaq, Icons.fiber_new_rounded, Colors.orange),
        _buildListTile('Sabqi (Recent)', hifz.sabqi, Icons.replay_rounded, Colors.blue),
        _buildListTile('Manzil (Old)', hifz.manzil, Icons.inventory_2_rounded, Colors.purple),
      ],
    );
  }

  Widget _buildListTile(String title, String subtitle, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color.withOpacity(0.1), child: Icon(icon, color: color)),
        title: Text(title),
        subtitle: Text(subtitle, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}
