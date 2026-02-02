import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class FeePaymentScreen extends StatefulWidget {
  final double amount;
  const FeePaymentScreen({super.key, required this.amount});

  @override
  State<FeePaymentScreen> createState() => _FeePaymentScreenState();
}

class _FeePaymentScreenState extends State<FeePaymentScreen> {
  String _selectedMethod = 'UPI';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Complete Payment')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text('Total Payable Amount', style: TextStyle(color: Colors.grey)),
                  Text(
                    '\$${widget.amount.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Text('Select Payment Method', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 16),
            _buildMethodTile('UPI', Icons.account_balance_wallet_outlined),
            _buildMethodTile('Credit/Debit Card', Icons.credit_card_outlined),
            _buildMethodTile('Net Banking', Icons.account_balance_outlined),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => _simulatePayment(context),
                child: const Text('Pay Successfully'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMethodTile(String method, IconData icon) {
    return RadioListTile<String>(
      value: method,
      groupValue: _selectedMethod,
      onChanged: (v) => setState(() => _selectedMethod = v!),
      title: Text(method),
      secondary: Icon(icon, color: AppTheme.primaryColor),
      contentPadding: EdgeInsets.zero,
    );
  }

  void _simulatePayment(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );
    
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context); // close loader
      _showSuccessDialog(context);
    });
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Icon(Icons.check_circle, color: Colors.green, size: 64),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Payment Successful!', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            SizedBox(height: 8),
            Text('Your tutorial fee has been successfully recorded.'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // dialog
              Navigator.pop(context); // screen
            },
            child: const Text('BACK TO DASHBOARD'),
          ),
        ],
      ),
    );
  }
}
