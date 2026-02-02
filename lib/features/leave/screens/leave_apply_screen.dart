import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/leave_bloc.dart';
import '../../../data/models/leave_model.dart';

class LeaveApplyScreen extends StatefulWidget {
  final String userId;
  final String userName;

  const LeaveApplyScreen({super.key, required this.userId, required this.userName});

  @override
  State<LeaveApplyScreen> createState() => _LeaveApplyScreenState();
}

class _LeaveApplyScreenState extends State<LeaveApplyScreen> {
  final _reasonController = TextEditingController();
  DateTime _startDate = DateTime.now().add(const Duration(days: 1));
  DateTime _endDate = DateTime.now().add(const Duration(days: 1));

  @override
  void initState() {
    super.initState();
    context.read<LeaveBloc>().add(ResetLeaveStatusEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Apply for Leave')),
      body: BlocListener<LeaveBloc, LeaveState>(
        listener: (context, state) {
          if (state.status == LeaveBlocStatus.submissionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Leave application submitted!')),
            );
            Navigator.pop(context);
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDatePicker('Start Date', _startDate, (d) => setState(() => _startDate = d)),
              const SizedBox(height: 16),
              _buildDatePicker('End Date', _endDate, (d) => setState(() => _endDate = d)),
              const SizedBox(height: 16),
              TextField(
                controller: _reasonController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'Reason for Leave',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: BlocBuilder<LeaveBloc, LeaveState>(
                  builder: (context, state) {
                    return ElevatedButton(
                      onPressed: state.status == LeaveBlocStatus.submitting
                          ? null
                          : () {
                              final request = LeaveRequestModel(
                                id: DateTime.now().millisecondsSinceEpoch.toString(),
                                userId: widget.userId,
                                userName: widget.userName,
                                startDate: _startDate,
                                endDate: _endDate,
                                reason: _reasonController.text,
                                submittedAt: DateTime.now(),
                              );
                              context.read<LeaveBloc>().add(SubmitLeaveEvent(request));
                            },
                      child: state.status == LeaveBlocStatus.submitting
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text('Submit Application'),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDatePicker(String label, DateTime selected, Function(DateTime) onSelect) {
    return InkWell(
      onTap: () async {
        final d = await showDatePicker(
          context: context,
          initialDate: selected,
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
        );
        if (d != null) onSelect(d);
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                Text('${selected.day}/${selected.month}/${selected.year}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
            const Icon(Icons.calendar_today_outlined, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
