import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/password_field.dart';
import '../utills/validators.dart';

class AdvancedRegistrationView extends StatefulWidget {
  const AdvancedRegistrationView({Key? key}) : super(key: key);

  @override
  _AdvancedRegistrationViewState createState() => _AdvancedRegistrationViewState();
}

class _AdvancedRegistrationViewState extends State<AdvancedRegistrationView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  
  final _passwordFocus = FocusNode();
  final _confirmFocus = FocusNode();

  String? _passwordError;
  String? _confirmError;

  @override
  void initState() {
    super.initState();
    _passwordFocus.addListener(() {
      if (!_passwordFocus.hasFocus) {
        _validatePassword(_passwordController.text);
      }
    });
    _confirmFocus.addListener(() {
      if (!_confirmFocus.hasFocus) {
        _validateConfirm(_confirmController.text);
      }
    });
  }

  void _validatePassword(String value) {
    setState(() {
      _passwordError = Validators.validatePassword(value);
      // Also validate confirm password if it's not empty
      if (_confirmController.text.isNotEmpty) {
        _confirmError = Validators.validateConfirmPassword(_confirmController.text, value);
      }
    });
  }

  void _validateConfirm(String value) {
    setState(() {
      _confirmError = Validators.validateConfirmPassword(value, _passwordController.text);
    });
  }

  void _submitForm() {
    if (_formKey.currentState!.validate() && _passwordError == null && _confirmError == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đăng ký thành công!')),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    _passwordFocus.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Đăng ký Tài khoản Nâng cao', style: TextStyle(fontSize: 14)),
        backgroundColor: const Color(0xFF1B4B43), // dark green
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Đăng ký Tài khoản',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              
              CustomTextField(
                labelText: 'Họ tên',
                controller: _nameController,
                validator: (val) => Validators.validateRequired(val),
              ),
              const SizedBox(height: 16),
              
              CustomTextField(
                labelText: 'Email',
                controller: _emailController,
                validator: (val) => Validators.validateRequired(val),
              ),
              const SizedBox(height: 16),
              
              PasswordField(
                labelText: 'Mật khẩu',
                controller: _passwordController,
                focusNode: _passwordFocus,
                errorText: _passwordError,
                onChanged: _validatePassword,
              ),
              const SizedBox(height: 16),
              
              PasswordField(
                labelText: 'Xác nhận mật khẩu',
                controller: _confirmController,
                focusNode: _confirmFocus,
                errorText: _confirmError,
                onChanged: _validateConfirm,
              ),
              const SizedBox(height: 48),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5B817E), // slightly lighter green
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Đăng ký',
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
