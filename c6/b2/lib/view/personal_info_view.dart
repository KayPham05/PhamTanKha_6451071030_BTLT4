import 'package:flutter/material.dart';
import '../utills/Validators.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/gender_dropdown.dart';
import '../widgets/marital_status_radio.dart';

class PersonalInfoView extends StatefulWidget {
  const PersonalInfoView({super.key});

  @override
  State<PersonalInfoView> createState() => _PersonalInfoViewState();
}

class _PersonalInfoViewState extends State<PersonalInfoView> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedGender = 'Nam';
  String _selectedMaritalStatus = 'Độc thân';
  double _income = 15.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FORM THÔNG TIN CÁ NHÂN"),
        backgroundColor: const Color(0xFF1A3F3A),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(label: "Họ và tên", hint: "Nhập tên của bạn"),

              CustomTextField(
                label: "Tuổi",
                hint: "Nhập tuổi của bạn",
                keyboardType: TextInputType.number,
                validator: Validators.validateAge,
              ),

              GenderDropdown(
                value: _selectedGender,
                onChanged: (val) => setState(() => _selectedGender = val),
              ),

              MaritalStatusRadio(
                groupValue: _selectedMaritalStatus,
                onChanged: (val) => setState(() => _selectedMaritalStatus = val),
              ),

              // Phần Slider giữ lại đây hoặc tách tiếp nếu muốn
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Mức thu nhập: ${_income.round()} tr VND",
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
              Slider(
                value: _income, min: 0, max: 50, divisions: 50,
                onChanged: (val) => setState(() => _income = val),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF1A3F3A),
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            print("Lưu dữ liệu thành công!");
          }
        },
        child: const Icon(Icons.save, color: Colors.white),
      ),
    );
  }
}