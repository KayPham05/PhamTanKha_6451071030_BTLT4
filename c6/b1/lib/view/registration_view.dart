import 'package:flutter/material.dart';
import '../utills/Validators.dart';
import '../widgets/input_field.dart';
import '../widgets/terms_checkbox.dart';

class RegistrationView extends StatefulWidget {
  const RegistrationView({super.key});

  @override
  State<RegistrationView> createState() => _RegistrationViewState();
}

class _RegistrationViewState extends State<RegistrationView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();

  bool _isAgreed = false;
  bool _isFormValid = false;

  void _updateFormState() {
    setState(() {
      _isFormValid = (_formKey.currentState?.validate() ?? false) && _isAgreed;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Đăng Ký Tài Khoản", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1A3F3A),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          onChanged: _updateFormState,
          child: Column(
            children: [
              const Icon(Icons.account_circle, size: 100, color: Colors.blueGrey),
              const SizedBox(height: 20),

              CustomInputField(
                controller: _nameController,
                label: "Họ và tên",
                hint: "Nguyen Van A",
                validator: Validators.validateName,
              ),
              const SizedBox(height: 16),

              CustomInputField(
                controller: _emailController,
                label: "Email",
                hint: "example@domain.com",
                validator: Validators.validateEmail,
              ),
              const SizedBox(height: 16),

              CustomInputField(
                controller: _passController,
                label: "Mật khẩu",
                hint: "********",
                isPassword: true,
                validator: Validators.validatePassword,
              ),

              TermsCheckbox(
                value: _isAgreed,
                onChanged: (val) {
                  setState(() => _isAgreed = val ?? false);
                  _updateFormState();
                },
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isFormValid ? () => print("Đăng ký thành công!") : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade300,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  ),
                  child: const Text("Đăng Ký", style: TextStyle(color: Colors.white, fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}