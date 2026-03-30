import 'package:flutter/material.dart';
import '../utills/validators.dart';
import '../widgets/labeled_checkbox.dart';
import '../widgets/labeled_radio.dart';
import '../widgets/section_header.dart';
import '../widgets/experience_slider.dart';

class AdvancedFormView extends StatefulWidget {
  const AdvancedFormView({Key? key}) : super(key: key);

  @override
  _AdvancedFormViewState createState() => _AdvancedFormViewState();
}

class _AdvancedFormViewState extends State<AdvancedFormView> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _dobController = TextEditingController();
  final _cvController = TextEditingController();

  // Focus Nodes
  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _phoneFocus = FocusNode();

  // State variables
  bool _isSubmitting = false;
  String _gender = 'Male';
  double _experience = 5.0;
  String? _selectedCountry = 'Vietnam';
  
  final Map<String, bool> _channels = {
    'Email': false,
    'Phone': false,
    'SMS': false,
  };

  final Map<String, bool> _skills = {
    'Python': true,
    'Dart': false,
    'Project Management': false,
  };

  final List<String> _countries = ['Vietnam', 'USA', 'Japan', 'UK', 'France'];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    _cvController.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    _phoneFocus.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1995, 5, 12),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
      });
    }
  }

  void _simulateFileUpload() {
    setState(() {
      _cvController.text = "CV_lanhuong.pdf";
    });
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    _nameController.clear();
    _emailController.clear();
    _phoneController.clear();
    _dobController.clear();
    _cvController.clear();
    setState(() {
      _gender = 'Male';
      _experience = 5.0;
      _selectedCountry = 'Vietnam';
      _channels.updateAll((key, value) => false);
      _skills.updateAll((key, value) => false);
      _skills['Python'] = true;
    });
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isSubmitting = true);
      await Future.delayed(const Duration(seconds: 2));
      setState(() => _isSubmitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Form submitted successfully (mock)')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced Form', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1B4B43),
        leading: const Icon(Icons.menu, color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle, color: Colors.white),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(title: 'Full Name'),
              TextFormField(
                controller: _nameController,
                focusNode: _nameFocus,
                textInputAction: TextInputAction.next,
                onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_emailFocus),
                decoration: const InputDecoration(
                  hintText: 'Full Name',
                  border: OutlineInputBorder(),
                  suffixText: 'Done',
                ),
                validator: Validators.validateRequired,
              ),
              const SizedBox(height: 16),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionHeader(title: 'Email'),
                        TextFormField(
                          controller: _emailController,
                          focusNode: _emailFocus,
                          textInputAction: TextInputAction.next,
                          onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_phoneFocus),
                          decoration: const InputDecoration(
                            hintText: 'Email',
                            border: OutlineInputBorder(),
                            suffixIcon: Icon(Icons.alternate_email),
                          ),
                          validator: Validators.validateEmail,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionHeader(title: 'Phone Number'),
                        TextFormField(
                          controller: _phoneController,
                          focusNode: _phoneFocus,
                          keyboardType: TextInputType.phone,
                          decoration: const InputDecoration(
                            hintText: '1223 456 7890',
                            border: OutlineInputBorder(),
                          ),
                          validator: Validators.validatePhone,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(onPressed: () {}, child: const Text('Next')),
              ),

              const SectionHeader(title: 'Preferred Communication Channels'),
              Wrap(
                spacing: 8,
                children: _channels.keys.map((key) {
                  return LabeledCheckbox(
                    label: key,
                    value: _channels[key]!,
                    onChanged: (val) => setState(() => _channels[key] = val!),
                  );
                }).toList(),
              ),

              const SectionHeader(title: 'Gender'),
              Row(
                children: ['Male', 'Female', 'other'].map((g) => LabeledRadio<String>(
                  label: g,
                  value: g,
                  groupValue: _gender,
                  onChanged: (val) => setState(() => _gender = val!),
                )).toList(),
              ),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionHeader(title: 'Country'),
                        DropdownButtonFormField<String>(
                          value: _selectedCountry,
                          decoration: const InputDecoration(border: OutlineInputBorder()),
                          items: _countries.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                          onChanged: (val) => setState(() => _selectedCountry = val),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionHeader(title: 'Experience (Years)'),
                        ExperienceSlider(
                          value: _experience,
                          onChanged: (val) => setState(() => _experience = val),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionHeader(title: 'Date of Birth'),
                        TextFormField(
                          controller: _dobController,
                          readOnly: true,
                          onTap: _selectDate,
                          decoration: const InputDecoration(
                            hintText: '12 / 05 / 1995',
                            border: OutlineInputBorder(),
                            suffixIcon: Icon(Icons.calendar_today),
                          ),
                          validator: Validators.validateRequired,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionHeader(title: 'Upload CV'),
                        TextFormField(
                          controller: _cvController,
                          readOnly: true,
                          onTap: _simulateFileUpload,
                          decoration: const InputDecoration(
                            hintText: 'Upload File',
                            border: OutlineInputBorder(),
                            suffixIcon: Icon(Icons.cloud_upload),
                          ),
                          validator: Validators.validateRequired,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              const SectionHeader(title: 'Skills'),
              Wrap(
                spacing: 8,
                children: _skills.keys.map((key) {
                  return LabeledCheckbox(
                    label: key,
                    value: _skills[key]!,
                    onChanged: (val) => setState(() => _skills[key] = val!),
                  );
                }).toList(),
              ),
              const SizedBox(height: 32),

              _buildActionButtons(),
              
              if (!_isSubmitting && _nameController.text.isNotEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 16.0),
                  child: Center(child: Text('Form submitted successfully (mock)', style: TextStyle(color: Colors.grey))),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: _isSubmitting ? null : _resetForm,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1B4B43),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            child: const Text('Reset Form', style: TextStyle(color: Colors.white)),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: _isSubmitting ? null : _submitForm,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFC49A6C),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            child: _isSubmitting
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                  )
                : const Text('Submit', style: TextStyle(color: Colors.white)),
          ),
        ),
      ],
    );
  }
}
