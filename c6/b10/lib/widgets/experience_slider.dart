import 'package:flutter/material.dart';

class ExperienceSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const ExperienceSlider({
    Key? key,
    required this.value,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Text('0'),
            Expanded(
              child: Slider(
                value: value,
                min: 0,
                max: 10,
                divisions: 10,
                activeColor: const Color(0xFF33888F),
                label: value.round().toString(),
                onChanged: onChanged,
              ),
            ),
            const Text('10'),
          ],
        ),
        Text('${value.round()} Years'),
      ],
    );
  }
}
