import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/file_picker_mock.dart';
import '../widgets/terms_checkbox.dart';
import '../utills/validators.dart';

class UploadView extends StatefulWidget {
  const UploadView({Key? key}) : super(key: key);

  @override
  _UploadViewState createState() => _UploadViewState();
}

class _UploadViewState extends State<UploadView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  
  String? _selectedFileName;
  bool _isConfirmed = false;

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (!_isConfirmed) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Vui lòng xác nhận thông tin')),
        );
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nộp hồ sơ thành công!')),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 5: Form upload hồ sơ', style: TextStyle(color: Colors.white),),
        backgroundColor: const Color(0xFF1B4B43), // dark green appBar
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                labelTitle: 'Họ và tên',
                labelText: 'Full Name',
                hintText: 'Nguyen Lan Huong',
                controller: _nameController,
                validator: (val) => Validators.validateRequired(val, 'Họ và tên'),
              ),
              const SizedBox(height: 24),
              
              CustomTextField(
                labelTitle: 'Email',
                labelText: 'Hint Email',
                hintText: 'lanhuong.nguyen@example.com',
                controller: _emailController,
                validator: (val) => Validators.validateRequired(val, 'Email'),
              ),
              const SizedBox(height: 24),
              
              FilePickerMock(
                fileName: _selectedFileName,
                validator: Validators.validateFile,
                onPickFile: () {
                  setState(() {
                    _selectedFileName = 'CV_6451071030'; // mock selection
                  });
                },
              ),
              const SizedBox(height: 32),
              
              TermsCheckbox(
                value: _isConfirmed,
                onChanged: (val) {
                  setState(() {
                    _isConfirmed = val ?? false;
                  });
                },
              ),
              const SizedBox(height: 32),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange[300], // light orange
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Nộp Hồ Sơ',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
