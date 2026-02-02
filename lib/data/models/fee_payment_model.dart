class FeePaymentModel {
  final String id;
  final String studentId;
  final double amount;
  final DateTime date;
  final String paymentMethod;
  final String remarks;

  FeePaymentModel({
    required this.id,
    required this.studentId,
    required this.amount,
    required this.date,
    required this.paymentMethod,
    this.remarks = '',
  });
}
