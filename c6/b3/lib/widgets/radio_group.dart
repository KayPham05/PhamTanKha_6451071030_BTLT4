import 'package:flutter/material.dart';

class RadioGroup extends StatelessWidget {
  final List<Map<String, dynamic>> options;
  final String groupValue;
  final ValueChanged<String?> onChanged;

  const RadioGroup({
    Key? key,
    required this.options,
    required this.groupValue,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: options.map((option) {
        final String value = option['value'];
        final String label = option['label'];
        final IconData icon = option['icon'];

        return RadioListTile<String>(
          title: Text(label),
          secondary: Icon(icon),
          value: value,
          groupValue: groupValue,
          onChanged: onChanged,
          controlAffinity: ListTileControlAffinity.trailing,
        );
      }).toList(),
    );
  }
}
