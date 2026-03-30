import 'package:flutter/material.dart';

class DatePickerField extends StatelessWidget {
  final DateTime? initialDate;
  final ValueChanged<DateTime> onDateSelected;
  final FormFieldValidator<DateTime>? validator;

  const DatePickerField({
    Key? key,
    required this.initialDate,
    required this.onDateSelected,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FormField<DateTime>(
      initialValue: initialDate,
      validator: validator,
      builder: (FormFieldState<DateTime> state) {
        return InkWell(
          onTap: () async {
            final DateTime? picked = await showDatePicker(
              context: context,
              initialDate: state.value ?? DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2101),
            );
            if (picked != null) {
              onDateSelected(picked);
              state.didChange(picked);
            }
          },
          child: InputDecorator(
            decoration: InputDecoration(
              hintText: 'Select Date',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              errorText: state.errorText,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  state.value == null
                      ? 'Select Date'
                      : '${state.value!.day}/${state.value!.month}/${state.value!.year}',
                  style: TextStyle(
                    color: state.value == null ? Colors.grey[600] : Colors.black87,
                  ),
                ),
                const Icon(Icons.calendar_today, color: Colors.brown),
              ],
            ),
          ),
        );
      },
    );
  }
}
