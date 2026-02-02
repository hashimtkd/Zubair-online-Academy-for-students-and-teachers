import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/theme/app_theme.dart';

class UploadNotesScreen extends StatefulWidget {
  const UploadNotesScreen({super.key});

  @override
  State<UploadNotesScreen> createState() => _UploadNotesScreenState();
}

class _UploadNotesScreenState extends State<UploadNotesScreen> {
  final _titleController = TextEditingController();
  final _batchController = TextEditingController();
  
  String? _selectedFilePath;
  String? _selectedFileName;
  bool _isImage = false;
  
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickFile() async {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.description),
              title: const Text('Pick Document (PDF, etc.)'),
              onTap: () async {
                Navigator.pop(context);
                FilePickerResult? result = await FilePicker.platform.pickFiles(
                  type: FileType.custom,
                  allowedExtensions: ['pdf', 'doc', 'docx', 'ppt', 'txt'],
                );
                if (result != null) {
                  setState(() {
                    _selectedFilePath = result.files.single.path;
                    _selectedFileName = result.files.single.name;
                    _isImage = false;
                  });
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Pick from Gallery'),
              onTap: () async {
                Navigator.pop(context);
                final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
                if (image != null) {
                  setState(() {
                    _selectedFilePath = image.path;
                    _selectedFileName = image.name;
                    _isImage = true;
                  });
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Capture with Camera'),
              onTap: () async {
                Navigator.pop(context);
                final XFile? image = await _picker.pickImage(source: ImageSource.camera);
                if (image != null) {
                  setState(() {
                    _selectedFilePath = image.path;
                    _selectedFileName = image.name;
                    _isImage = true;
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Notes')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _batchController,
              decoration: InputDecoration(
                labelText: 'Target Batch',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 32),
            GestureDetector(
              onTap: _pickFile,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
                decoration: BoxDecoration(
                  border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3), width: 1),
                  borderRadius: BorderRadius.circular(16),
                  color: AppTheme.primaryColor.withOpacity(0.05),
                ),
                child: Column(
                  children: [
                    if (_isImage && _selectedFilePath != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(File(_selectedFilePath!), height: 100, width: 100, fit: BoxFit.cover),
                      )
                    else
                      Icon(
                        _selectedFileName != null ? Icons.insert_drive_file : Icons.cloud_upload_outlined, 
                        size: 64, 
                        color: AppTheme.primaryColor
                      ),
                    const SizedBox(height: 16),
                    Text(
                      _selectedFileName ?? 'Tap to select PDF or Image', 
                      textAlign: TextAlign.center,
                      style: TextStyle(color: _selectedFileName != null ? Colors.black87 : Colors.grey, fontWeight: _selectedFileName != null ? FontWeight.bold : FontWeight.normal),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 48),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _selectedFileName == null 
                  ? null 
                  : () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Notes shared successfully!')),
                      );
                      Navigator.pop(context);
                    },
                child: const Text('Share Notes'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
