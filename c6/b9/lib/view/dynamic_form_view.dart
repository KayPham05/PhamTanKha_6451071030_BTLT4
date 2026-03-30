import 'package:flutter/material.dart';
import '../widgets/phone_input_field.dart';
import '../utills/validators.dart';

class DynamicFormView extends StatefulWidget {
  const DynamicFormView({Key? key}) : super(key: key);

  @override
  _DynamicFormViewState createState() => _DynamicFormViewState();
}

class _DynamicFormViewState extends State<DynamicFormView> {
  final _formKey = GlobalKey<FormState>();
  final List<TextEditingController> _controllers = [TextEditingController()];

  void _addPhoneField() {
    setState(() {
      _controllers.add(TextEditingController());
    });
  }

  void _removePhoneField(int index) {
    if (_controllers.length > 1) {
      setState(() {
        final removedController = _controllers.removeAt(index);
        removedController.dispose();
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Phải có ít nhất 1 số điện thoại.')),
      );
    }
  }

  void _submitAll() {
    if (_formKey.currentState!.validate()) {
      // Collect data
      final phones = _controllers.map((c) => c.text).toList();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Submit thành công: ${phones.join(', ')}')),
      );
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thêm Số Điện Thoại'),
        backgroundColor: const Color(0xFF33888F),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle, color: Colors.white),
            onPressed: () {},
          )
        ],
      ),
      backgroundColor: const Color(0xFFEDF7F6),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16.0),
                  // itemCount: Header (1) + Controllers (N) + Add Button (1)
                  itemCount: _controllers.length + 2,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return const Padding(
                        padding: EdgeInsets.only(bottom: 16.0),
                        child: Text(
                          'Thông tin liên hệ',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      );
                    }
                    
                    final fieldIndex = index - 1;
                    
                    if (fieldIndex == _controllers.length) {
                       return Center(
                         child: Padding(
                           padding: const EdgeInsets.symmetric(vertical: 8.0),
                           child: ElevatedButton.icon(
                             onPressed: _addPhoneField,
                             icon: const Icon(Icons.add, color: Colors.white, size: 18),
                             label: const Text('Thêm số điện thoại', style: TextStyle(color: Colors.white)),
                             style: ElevatedButton.styleFrom(
                               backgroundColor: const Color(0xFF2E9493),
                               shape: RoundedRectangleBorder(
                                 borderRadius: BorderRadius.circular(20),
                               ),
                             ),
                           ),
                         ),
                       );
                    }
                    
                    return PhoneInputField(
                      key: ObjectKey(_controllers[fieldIndex]),
                      index: fieldIndex,
                      controller: _controllers[fieldIndex],
                      onRemove: () => _removePhoneField(fieldIndex),
                      validator: Validators.validatePhone,
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                   width: double.infinity,
                   child: ElevatedButton(
                     onPressed: _submitAll,
                     style: ElevatedButton.styleFrom(
                       backgroundColor: const Color(0xFF2E9493),
                       padding: const EdgeInsets.symmetric(vertical: 16),
                       shape: RoundedRectangleBorder(
                         borderRadius: BorderRadius.circular(8),
                       ),
                     ),
                     child: const Text('Submit Tất Cả', style: TextStyle(color: Colors.white, fontSize: 16)),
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
