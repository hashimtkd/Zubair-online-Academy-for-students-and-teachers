import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/tracking_bloc.dart';
import '../../../data/models/fee_payment_model.dart';
import '../../../core/theme/app_theme.dart';

class FeeManagementScreen extends StatefulWidget {
  final String studentId;
  final String studentName;

  const FeeManagementScreen({super.key, required this.studentId, required this.studentName});

  @override
  State<FeeManagementScreen> createState() => _FeeManagementScreenState();
}

class _FeeManagementScreenState extends State<FeeManagementScreen> {
  final _amountController = TextEditingController();
  String _paymentMethod = 'Cash';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TrackingBloc()..add(LoadFeeHistoryEvent(widget.studentId)),
      child: Scaffold(
        appBar: AppBar(title: Text('Fee: ${widget.studentName}')),
        body: Column(
          children: [
            _buildPaymentForm(context),
            const Divider(height: 1),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text('Payment History', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              ),
            ),
            Expanded(child: _buildHistoryList()),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentForm(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Record New Payment', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          TextField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Amount Paid',
              prefixText: '\$ ',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: _paymentMethod,
            decoration: InputDecoration(
              labelText: 'Payment Method',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
            items: ['Cash', 'Card', 'Bank Transfer', 'UPI'].map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
            onChanged: (v) => setState(() => _paymentMethod = v!),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: BlocBuilder<TrackingBloc, TrackingState>(
              builder: (context, state) {
                return ElevatedButton(
                  onPressed: state.isLoading ? null : () {
                    if (_amountController.text.isNotEmpty) {
                      final payment = FeePaymentModel(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        studentId: widget.studentId,
                        amount: double.parse(_amountController.text),
                        date: DateTime.now(),
                        paymentMethod: _paymentMethod,
                      );
                      context.read<TrackingBloc>().add(RecordPaymentEvent(payment));
                      _amountController.clear();
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Payment recorded!')));
                    }
                  },
                  child: state.isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text('Record Payment'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryList() {
    return BlocBuilder<TrackingBloc, TrackingState>(
      builder: (context, state) {
        if (state.isLoading && state.payments.isEmpty) return const Center(child: CircularProgressIndicator());
        return ListView.builder(
          itemCount: state.payments.length,
          itemBuilder: (context, index) {
            final p = state.payments[index];
            return ListTile(
              leading: const CircleAvatar(backgroundColor: Colors.green, child: Icon(Icons.receipt_long_rounded, color: Colors.white, size: 20)),
              title: Text('\$${p.amount.toStringAsFixed(2)}'),
              subtitle: Text('${p.paymentMethod} • ${p.date.day}/${p.date.month}/${p.date.year}'),
              trailing: const Icon(Icons.check_circle, color: Colors.green, size: 16),
            );
          },
        );
      },
    );
  }
}
