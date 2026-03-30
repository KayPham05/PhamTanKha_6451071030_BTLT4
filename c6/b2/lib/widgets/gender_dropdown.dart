import 'package:flutter/material.dart';

class GenderDropdown extends StatelessWidget {
  final String? value;
  final Function(String?) onChanged;

  const GenderDropdown({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Giới tính", style: TextStyle(fontWeight: FontWeight.bold)),
        DropdownButtonFormField<String>(
          value: value,
          items: ["Nam", "Nữ", "Khác"].map((val) =>
              DropdownMenuItem(value: val, child: Text(val))
          ).toList(),
          onChanged: onChanged,
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}