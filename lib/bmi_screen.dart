import 'package:flutter/material.dart';

class HeightSelection {
  final int feet;
  final int inches;

  const HeightSelection({required this.feet, required this.inches});

  int get totalInches => feet * 12 + inches;
}

double deriveBmiValue({required HeightSelection stature, required double pounds}) {
  final double metres = (stature.totalInches * 2.54) / 100;
  final double kilograms = pounds / 2.2;
  return kilograms / (metres * metres);
}

String describeBmiBand(double bmiNumber) {
  if (bmiNumber < 18.5) return 'Underweight';
  if (bmiNumber < 25) return 'Healthy Weight Range';
  if (bmiNumber < 30) return 'Overweight';
  return 'Severely Overweight';
}

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  final TextEditingController _poundController = TextEditingController();

  int? _feetChoice;
  int? _inchChoice;
  double? _bmiOutput;
  String? _bandOutput;
  String? _warningText;

  final List<int> _feetList = [3, 4, 5, 6, 7];
  final List<int> _inchList = List<int>.generate(12, (index) => index);

  void _processEntry() {
    final String notice = _validateForm();
    if (notice.isNotEmpty) {
      setState(() {
        _warningText = notice;
        _bmiOutput = null;
        _bandOutput = null;
      });
      return;
    }

    final HeightSelection stature = HeightSelection(
      feet: _feetChoice!,
      inches: _inchChoice!,
    );
    final double enteredPounds = double.parse(_poundController.text);
    final double computedBmi = deriveBmiValue(
      stature: stature,
      pounds: enteredPounds,
    );

    setState(() {
      _warningText = null;
      _bmiOutput = computedBmi;
      _bandOutput = describeBmiBand(computedBmi);
    });
  }

  String _validateForm() {
    if (_feetChoice == null) return 'enter feet';
    if (_inchChoice == null) return 'enter inches';
    if (_poundController.text.trim().isEmpty) return 'enter weight';
    final double? parsedWeight = double.tryParse(_poundController.text.trim());
    if (parsedWeight == null) return 'enter weight';
    return '';
  }

  @override
  void dispose() {
    _poundController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI Calculator'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(height: 12),
            Row(
              children: <Widget>[
                Expanded(
                  child: DropdownButtonFormField<int>(
                    key: const Key('feetSelector'),
                    decoration: const InputDecoration(labelText: 'Feet'),
                    value: _feetChoice,
                    items: _feetList
                        .map(
                          (int option) => DropdownMenuItem<int>(
                            value: option,
                            child: Text(option.toString()),
                          ),
                        )
                        .toList(),
                    onChanged: (int? value) {
                      setState(() {
                        _feetChoice = value;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: DropdownButtonFormField<int>(
                    key: const Key('inchSelector'),
                    decoration: const InputDecoration(labelText: 'Inches'),
                    value: _inchChoice,
                    items: _inchList
                        .map(
                          (int option) => DropdownMenuItem<int>(
                            value: option,
                            child: Text(option.toString()),
                          ),
                        )
                        .toList(),
                    onChanged: (int? value) {
                      setState(() {
                        _inchChoice = value;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            TextField(
              key: const Key('poundsInput'),
              controller: _poundController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'weight (lbs)'),
            ),
            const SizedBox(height: 22),
            ElevatedButton(
              onPressed: _processEntry,
              child: const Text('Calculate'),
            ),
            const SizedBox(height: 22),
            if (_warningText != null)
              Text(
                _warningText!,
                key: const Key('warningLabel'),
                style: const TextStyle(color: Colors.red),
              ),
            if (_bmiOutput != null) ...<Widget>[
              Text(
                'BMI: ${_bmiOutput!.toStringAsFixed(2)}',
                key: const Key('bmiValueLabel'),
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Text(
                _bandOutput ?? '',
                key: const Key('bmiBandLabel'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
