import 'package:flutter/material.dart';

class AvatarPickerMock extends StatelessWidget {
  final VoidCallback onPickAvatar;

  const AvatarPickerMock({
    Key? key,
    required this.onPickAvatar,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CircleAvatar(
          radius: 50,
          backgroundColor: Colors.grey,
          backgroundImage: AssetImage('b7/assets/avatar.png'), // Placeholder image
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          onPressed: onPickAvatar,
          icon: const Icon(Icons.image, size: 18, color: Colors.black87),
          label: const Text('Change Avatar', style: TextStyle(color: Colors.black87)),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            side: const BorderSide(color: Colors.grey, width: 0.5),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
      ],
    );
  }
}
