import 'package:flutter/material.dart';

class MaritalStatusRadio extends StatelessWidget {
  final String groupValue;
  final Function(String) onChanged;

  const MaritalStatusRadio({super.key, required this.groupValue, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Tình trạng hôn nhân", style: TextStyle(fontWeight: FontWeight.bold)),
        RadioListTile(
          title: const Text("Độc thân"),
          value: "Độc thân",
          groupValue: groupValue,
          onChanged: (val) => onChanged(val!),
        ),
        RadioListTile(
          title: const Text("Kết hôn"),
          value: "Kết hôn",
          groupValue: groupValue,
          onChanged: (val) => onChanged(val!),
        ),
        RadioListTile(
          title: const Text("Ly hôn"),
          value: "Ly hôn",
          groupValue: groupValue,
          onChanged: (val) => onChanged(val!),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}