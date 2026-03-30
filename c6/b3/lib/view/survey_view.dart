import 'package:flutter/material.dart' hide RadioGroup;
import '../widgets/checkbox_group.dart';
import '../widgets/radio_group.dart';
import '../widgets/custom_text_field.dart';
import '../utills/validators.dart';

class SurveyView extends StatefulWidget {
  const SurveyView({Key? key}) : super(key: key);

  @override
  _SurveyViewState createState() => _SurveyViewState();
}

class _SurveyViewState extends State<SurveyView> {
  final _formKey = GlobalKey<FormState>();
  final _noteController = TextEditingController();
  
  List<String> _selectedInterests = [];
  String _satisfactionLevel = 'binh_thuong'; // default

  final List<Map<String, dynamic>> _interests = [
    {'value': 'phim_anh', 'label': 'Phim ảnh (Movies)', 'icon': Icons.movie},
    {'value': 'the_thao', 'label': 'Thể thao (Sports)', 'icon': Icons.sports_basketball},
    {'value': 'am_nhac', 'label': 'Âm nhạc (Music)', 'icon': Icons.music_note},
    {'value': 'du_lich', 'label': 'Du lịch (Travel)', 'icon': Icons.flight},
  ];

  final List<Map<String, dynamic>> _satisfactionLevels = [
    {'value': 'hai_long', 'label': 'Hài lòng (Satisfied)', 'icon': Icons.sentiment_satisfied_alt},
    {'value': 'binh_thuong', 'label': 'Bình thường (Neutral)', 'icon': Icons.sentiment_neutral},
    {'value': 'chua_hai_long', 'label': 'Chưa hài lòng (Unsatisfied)', 'icon': Icons.sentiment_dissatisfied},
  ];

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      // Show success
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Khảo sát đã được gửi')),
      );
    }
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Survey'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'SỞ THÍCH (INTERESTS)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              CheckboxGroup(
                options: _interests,
                initialValue: _selectedInterests,
                validator: (val) => Validators.validateSurveyCheckboxes(val ?? []),
                onSaved: (val) {
                  _selectedInterests = val ?? [];
                },
              ),
              const SizedBox(height: 24),
              const Text(
                'MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              RadioGroup(
                options: _satisfactionLevels,
                groupValue: _satisfactionLevel,
                onChanged: (val) {
                  setState(() {
                    _satisfactionLevel = val!;
                  });
                },
              ),
              const SizedBox(height: 24),
              const Text(
                'GHI CHÚ THÊM (ADDITIONAL NOTES)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              CustomTextField(
                hintText: 'Ghi chú thêm...',
                controller: _noteController,
                maxLines: 4,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  child: const Text('Gửi Khảo Sát'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
