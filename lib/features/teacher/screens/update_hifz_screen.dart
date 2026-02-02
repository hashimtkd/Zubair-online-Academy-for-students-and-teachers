import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/teacher_bloc.dart';
import '../../../data/models/student_model.dart';
import '../../../data/models/hifz_model.dart';
import '../../../core/theme/app_theme.dart';

class UpdateHifzScreen extends StatefulWidget {
  final StudentModel student;

  const UpdateHifzScreen({super.key, required this.student});

  @override
  State<UpdateHifzScreen> createState() => _UpdateHifzScreenState();
}

class _UpdateHifzScreenState extends State<UpdateHifzScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _paraController;
  late TextEditingController _surahController;
  late TextEditingController _pageController;
  late TextEditingController _lineController;
  late TextEditingController _sabaqController;
  late TextEditingController _sabqiController;
  late TextEditingController _manzilController;

  @override
  void initState() {
    super.initState();
    final hifz = widget.student.hifzProgress;
    _paraController = TextEditingController(text: hifz?.currentPara.toString() ?? '1');
    _surahController = TextEditingController(text: hifz?.currentSurah ?? '');
    _pageController = TextEditingController(text: hifz?.currentPage.toString() ?? '1');
    _lineController = TextEditingController(text: hifz?.currentLine.toString() ?? '1');
    _sabaqController = TextEditingController(text: hifz?.sabaq ?? '');
    _sabqiController = TextEditingController(text: hifz?.sabqi ?? '');
    _manzilController = TextEditingController(text: hifz?.manzil ?? '');
  }

  @override
  void dispose() {
    _paraController.dispose();
    _surahController.dispose();
    _pageController.dispose();
    _lineController.dispose();
    _sabaqController.dispose();
    _sabqiController.dispose();
    _manzilController.dispose();
    super.dispose();
  }

  void _submitUpdate() {
    if (_formKey.currentState!.validate()) {
      final updatedHifz = HifzProgressModel(
        currentPara: int.parse(_paraController.text),
        currentSurah: _surahController.text,
        currentPage: int.parse(_pageController.text),
        currentLine: int.parse(_lineController.text),
        sabaq: _sabaqController.text,
        sabqi: _sabqiController.text,
        manzil: _manzilController.text,
        lastUpdated: DateTime.now(),
      );

      final updatedStudent = widget.student.copyWith(hifzProgress: updatedHifz);
      context.read<TeacherBloc>().add(UpdateStudentEvent(updatedStudent));
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Hifz progress updated successfully!')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Update Hifz: ${widget.student.name}')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle('Current Position'),
                Row(
                  children: [
                     Expanded(child: _buildTextField(_paraController, 'Para', TextInputType.number)),
                     const SizedBox(width: 16),
                     Expanded(child: _buildTextField(_pageController, 'Page', TextInputType.number)),
                     const SizedBox(width: 16),
                     Expanded(child: _buildTextField(_lineController, 'Line (1-15)', TextInputType.number)),
                  ],
                ),
                const SizedBox(height: 16),
                _buildTextField(_surahController, 'Surah Name'),
                
                const SizedBox(height: 32),
                _buildSectionTitle('Daily Lessons'),
                _buildTextField(_sabaqController, 'Sabaq (New Lesson)'),
                const SizedBox(height: 16),
                _buildTextField(_sabqiController, 'Sabqi (Recent Revision)'),
                const SizedBox(height: 16),
                _buildTextField(_manzilController, 'Manzil (Old Revision)'),
                
                const SizedBox(height: 48),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _submitUpdate,
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
                    child: const Text('Update Progress', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, [TextInputType? type]) {
    return TextFormField(
      controller: controller,
      keyboardType: type,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey.withOpacity(0.05),
      ),
      validator: (v) => v!.isEmpty ? 'Required' : null,
    );
  }
}
