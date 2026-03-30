import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';
import '../utills/validators.dart';

class StepOneForm extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  
  const StepOneForm({Key? key, required this.formKey}) : super(key: key);

  @override
  _StepOneFormState createState() => _StepOneFormState();
}

class _StepOneFormState extends State<StepOneForm> {
  final _nameController = TextEditingController(text: 'Phạm Tấn Kha ');
  final _emailController = TextEditingController(text: '6451071030@gmail.com.com');
  final _phoneController = TextEditingController(text: '(+84) 912 345 678');
  final _addressController = TextEditingController();

  bool _isNameValid = true;
  bool _isEmailValid = true;
  bool _isPhoneValid = true;
  bool _isAddressValid = false;

  void _validateField(String value, String field, Function(bool) updateState) {
    setState(() {
      updateState(value.isNotEmpty);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        children: [
          _buildAvatar(),
          const SizedBox(height: 24),
          CustomTextField(
            labelText: 'Full Name',
            hintText: 'Enter name',
            controller: _nameController,
            isValid: _isNameValid,
            validator: (val) {
              final err = Validators.validateRequired(val, 'name');
              Future.microtask(() => _validateField(val ?? '', 'name', (v) => _isNameValid = v));
              return err;
            },
          ),
          const SizedBox(height: 16),
          CustomTextField(
            labelText: 'Email Address',
            hintText: 'Enter email',
            controller: _emailController,
            isValid: _isEmailValid,
            validator: (val) {
              final err = Validators.validateRequired(val, 'email');
              Future.microtask(() => _validateField(val ?? '', 'email', (v) => _isEmailValid = v));
              return err;
            },
          ),
          const SizedBox(height: 16),
          CustomTextField(
            labelText: 'Phone Number',
            hintText: 'Enter phone',
            controller: _phoneController,
            isValid: _isPhoneValid,
            validator: (val) {
              final err = Validators.validateRequired(val, 'phone');
              Future.microtask(() => _validateField(val ?? '', 'phone', (v) => _isPhoneValid = v));
              return err;
            },
          ),
          const SizedBox(height: 16),
          CustomTextField(
            labelText: 'Current Address',
            hintText: 'Enter address',
            controller: _addressController,
            isValid: _isAddressValid,
            validator: (val) {
               final err = Validators.validateRequired(val, 'address');
               Future.microtask(() => _validateField(val ?? '', 'address', (v) => _isAddressValid = v));
               return err;
            },
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _buildLocationButton('City', 'incomplete'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildLocationButton('District', 'incomplete'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildLocationButton('Ward', 'incomplete'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        const CircleAvatar(
          radius: 40,
          backgroundColor: Colors.grey,
          backgroundImage: AssetImage('b8/assets/avatar.png'),
        ),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: const BoxDecoration(
            color: Color(0xFF2E3B6E), // dark blue native color
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.edit, size: 14, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildLocationButton(String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        border: Border.all(color: Colors.grey[400]!),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        children: [
          Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          Text(subtitle, style: const TextStyle(fontSize: 10, color: Colors.red)),
        ],
      ),
    );
  }
}
