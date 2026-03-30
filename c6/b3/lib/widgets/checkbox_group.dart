import 'package:flutter/material.dart';

class CheckboxGroup extends FormField<List<String>> {
  CheckboxGroup({
    Key? key,
    required List<Map<String, dynamic>> options,
    FormFieldSetter<List<String>>? onSaved,
    FormFieldValidator<List<String>>? validator,
    List<String> initialValue = const [],
  }) : super(
          key: key,
          onSaved: onSaved,
          validator: validator,
          initialValue: initialValue,
          builder: (FormFieldState<List<String>> state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...options.map((option) {
                  final String value = option['value'];
                  final String label = option['label'];
                  final IconData icon = option['icon'];
                  final bool isChecked = state.value!.contains(value);

                  return CheckboxListTile(
                    title: Text(label),
                    secondary: Icon(icon),
                    value: isChecked,
                    onChanged: (bool? checked) {
                      List<String> currentValues = List.from(state.value!);
                      if (checked == true) {
                        currentValues.add(value);
                      } else {
                        currentValues.remove(value);
                      }
                      state.didChange(currentValues);
                    },
                    controlAffinity: ListTileControlAffinity.trailing,
                  );
                }).toList(),
                if (state.hasError)
                  Padding(
                    padding: const EdgeInsets.only(left: 16, top: 8),
                    child: Row(
                      children: [
                        Icon(Icons.error, color: Colors.red, size: 20),
                        SizedBox(width: 8),
                        Text(
                          state.errorText!,
                          style: TextStyle(color: Colors.red),
                        ),
                      ],
                    ),
                  ),
              ],
            );
          },
        );
}
