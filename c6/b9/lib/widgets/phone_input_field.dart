import 'package:flutter/material.dart';

class PhoneInputField extends StatefulWidget {
  final int index;
  final TextEditingController controller;
  final VoidCallback onRemove;
  final FormFieldValidator<String>? validator;

  const PhoneInputField({
    Key? key,
    required this.index,
    required this.controller,
    required this.onRemove,
    this.validator,
  }) : super(key: key);

  @override
  _PhoneInputFieldState createState() => _PhoneInputFieldState();
}

class _PhoneInputFieldState extends State<PhoneInputField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
           BoxShadow(
             color: Colors.grey.withOpacity(0.1),
             spreadRadius: 1,
             blurRadius: 4,
             offset: const Offset(0, 2),
           ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: FormField<String>(
              initialValue: widget.controller.text,
              validator: widget.validator,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              builder: (FormFieldState<String> state) {
                final bool isValid = state.value != null && state.value!.isNotEmpty && !state.hasError;
                
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Số điện thoại ${widget.index + 1}',
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.phone_outlined, color: Colors.grey),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: widget.controller,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(vertical: 8),
                            ),
                            onChanged: (val) {
                               state.didChange(val);
                            },
                          ),
                        ),
                        if (state.hasError)
                           const Icon(Icons.error, color: Colors.red, size: 20)
                        else if (isValid)
                           const Icon(Icons.check_circle, color: Colors.green, size: 20),
                      ],
                    ),
                    const Divider(height: 1, thickness: 1),
                    const SizedBox(height: 4),
                    Text(
                      state.hasError ? state.errorText! : (isValid ? 'Valid' : ''),
                      style: TextStyle(
                         color: state.hasError ? Colors.red : Colors.green,
                         fontSize: 11,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: widget.onRemove,
          ),
        ],
      ),
    );
  }
}
