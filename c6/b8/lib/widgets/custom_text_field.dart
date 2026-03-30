import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String labelText;
  final TextEditingController controller;
  final String hintText;
  final FormFieldValidator<String>? validator;
  final bool isValid;

  const CustomTextField({
    Key? key,
    required this.labelText,
    required this.controller,
    required this.hintText,
    this.validator,
    this.isValid = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: isValid ? Colors.green : Colors.grey),
          borderRadius: BorderRadius.circular(4),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: isValid ? Colors.green : Theme.of(context).primaryColor),
          borderRadius: BorderRadius.circular(4),
        ),
        suffixIcon: isValid 
            ? const Icon(Icons.check_circle, color: Colors.green, size: 20)
            : null,
      ),
    );
  }
}
