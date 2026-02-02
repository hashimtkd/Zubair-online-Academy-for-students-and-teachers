import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../bloc/student_bloc.dart';
import '../../tracking/bloc/tracking_bloc.dart';
import '../../tracking/screens/fee_payment_screen.dart';
import '../../../core/utils/responsive_helper.dart';

class FeeStatusScreen extends StatelessWidget {
  const FeeStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final studentId = context.read<StudentBloc>().state.student?.admissionNo ?? 'STUD001';

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TrackingBloc>().add(LoadFeeHistoryEvent(studentId));
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Fee Status')),
      body: BlocBuilder<StudentBloc, StudentState>(
        builder: (context, studentState) {
          final feeDue = studentState.student?.feeDue ?? 0.0;
          final double padding = ResponsiveHelper.getInternalPadding(context);
          
          return SingleChildScrollView(
            padding: EdgeInsets.all(padding),
            child: Column(
              children: [
                if (ResponsiveHelper.isMobile(context))
                  _buildSummarySection(feeDue)
                else
                  _buildDesktopSummary(feeDue),
                const SizedBox(height: 32),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Payment History', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                ),
                const SizedBox(height: 16),
                BlocBuilder<TrackingBloc, TrackingState>(
                  builder: (context, trackingState) {
                    if (trackingState.isLoading) return const Center(child: CircularProgressIndicator());
                    if (trackingState.payments.isEmpty) return const Center(child: Text('No payment history found.'));
                    
                    return Column(
                      children: trackingState.payments.map((p) => _buildHistoryItem(
                        '${DateFormat('MMMM yyyy').format(p.date)}',
                        '\$${p.amount.toStringAsFixed(2)}',
                        'Paid via ${p.paymentMethod}',
                        Colors.green,
                      )).toList(),
                    );
                  },
                ),
                const SizedBox(height: 48),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => FeePaymentScreen(amount: feeDue)),
                    );
                  },
                  child: const Text('Pay Now'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDesktopSummary(double feeDue) {
    return Row(
      children: [
        Expanded(flex: 2, child: _buildSummarySection(feeDue)),
        const SizedBox(width: 24),
        Expanded(
          flex: 1,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.05),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.blue.withOpacity(0.1)),
            ),
            child: Column(
              children: [
                const Icon(Icons.info_outline, color: Colors.blue),
                const SizedBox(height: 8),
                const Text('Pay on time to avoid late fees', textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummarySection(double feeDue) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: feeDue > 0 ? Colors.red.withOpacity(0.1) : Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: (feeDue > 0 ? Colors.red : Colors.green).withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(
            feeDue > 0 ? Icons.warning_amber_rounded : Icons.check_circle_outline_rounded,
            color: feeDue > 0 ? Colors.red : Colors.green,
            size: 40,
          ),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                feeDue > 0 ? 'Pending Payment' : 'No Dues',
                style: TextStyle(fontWeight: FontWeight.bold, color: feeDue > 0 ? Colors.red : Colors.green, fontSize: 18),
              ),
              Text(
                'Amount Due: \$${feeDue.toStringAsFixed(2)}',
                style: TextStyle(color: feeDue > 0 ? Colors.redAccent : Colors.green),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(String title, String amount, String subtitle, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(amount, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text('SUCCESS', style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
