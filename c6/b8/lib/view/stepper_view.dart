import 'package:flutter/material.dart';
import '../widgets/step_one_form.dart';

class StepperView extends StatefulWidget {
  const StepperView({Key? key}) : super(key: key);

  @override
  _StepperViewState createState() => _StepperViewState();
}

class _StepperViewState extends State<StepperView> {
  int _currentStep = 0;
  final _step1FormKey = GlobalKey<FormState>();
  final _step2FormKey = GlobalKey<FormState>();

  double _sliderValue = 50;

  void _onStepContinue() {
    if (_currentStep == 0) {
      if (_step1FormKey.currentState!.validate()) {
        setState(() {
          _currentStep++;
        });
      }
    } else if (_currentStep == 1) {
      // Step 2 doesn't have much to validate in a slider mock
      setState(() {
        _currentStep++;
      });
    } else {
      // Final step
      ScaffoldMessenger.of(context).showSnackBar(
         const SnackBar(content: Text('Profile Completed!')),
      );
    }
  }

  void _onStepCancel() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
    } else {
      // cancel out of form entirely
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Complete Profile'),
        backgroundColor: const Color(0xFF2E3B6E), // dark blue
        actions: [
          TextButton(
            onPressed: () {
               Navigator.of(context).pop();
            },
            child: const Text('Cancel', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Theme(
        data: ThemeData(
          colorScheme: Theme.of(context).colorScheme.copyWith(
            primary: const Color(0xFF2E3B6E),
          ),
        ),
        child: Stepper(
          type: StepperType.horizontal,
          currentStep: _currentStep,
          onStepContinue: _onStepContinue,
          onStepCancel: _onStepCancel,
          controlsBuilder: (context, details) {
            if (_currentStep == 0) {
              return Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: details.onStepContinue,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange, // Orange continue button
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text('Continue to Preferences', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: details.onStepCancel,
                      child: const Text('Save Draft', style: TextStyle(color: Colors.black54)),
                    ),
                  ],
                ),
              );
            } else if (_currentStep == 1) {
               return Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: details.onStepContinue,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                        ),
                        child: const Text('Continue to Confirmation', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: details.onStepCancel,
                      child: const Text('Back', style: TextStyle(color: Colors.black54)),
                    ),
                  ],
                ),
              );
            } else {
              return Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: details.onStepContinue,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                        ),
                        child: const Text('Submit Profile', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: details.onStepCancel,
                      child: const Text('Back', style: TextStyle(color: Colors.black54)),
                    ),
                  ],
                ),
              );
            }
          },
          steps: [
            Step(
              title: const Text('Personal Info', style: TextStyle(fontSize: 10)),
              isActive: _currentStep >= 0,
              state: _currentStep > 0 ? StepState.complete : StepState.indexed,
              content: StepOneForm(formKey: _step1FormKey),
            ),
            Step(
              title: const Text('Preferences', style: TextStyle(fontSize: 10)),
              isActive: _currentStep >= 1,
              state: _currentStep > 1 ? StepState.complete : StepState.indexed,
              content: Form(
                key: _step2FormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Select your preference level:', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    Slider(
                      value: _sliderValue,
                      min: 0,
                      max: 100,
                      divisions: 10,
                      label: _sliderValue.round().toString(),
                      onChanged: (double value) {
                        setState(() {
                          _sliderValue = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            Step(
              title: const Text('Confirmation', style: TextStyle(fontSize: 10)),
              isActive: _currentStep >= 2,
              content: const Center(
                child: Text('Please confirm your details and submit.'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
