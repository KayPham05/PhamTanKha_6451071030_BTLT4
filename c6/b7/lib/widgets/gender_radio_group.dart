import 'package:flutter/material.dart';

class GenderRadioGroup extends StatelessWidget {
  final String groupValue;
  final ValueChanged<String?> onChanged;

  const GenderRadioGroup({
    Key? key,
    required this.groupValue,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Gender',
          style: TextStyle(color: Colors.grey, fontSize: 13),
          textAlign: TextAlign.left,
        ),
        Row(
          children: [
            _buildRadio('Female', 'female'),
            _buildRadio('Male', 'male'),
            _buildRadio('Other', 'other'),
          ],
        ),
      ],
    );
  }

  Widget _buildRadio(String label, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          value: value,
          groupValue: groupValue,
          onChanged: onChanged,
          activeColor: Colors.grey[700],
        ),
        const SizedBox(width:8),
        Text(label, style: TextStyle(color: Colors.grey[700])),
      ],
    );
  }
}
