import 'package:flutter/material.dart';

class WasteLogScreen extends StatefulWidget {
  static const routeName = '/waste-log';
  const WasteLogScreen({super.key});

  @override
  State<WasteLogScreen> createState() => _WasteLogScreenState();
}

class _WasteLogScreenState extends State<WasteLogScreen> {
  final _formKey = GlobalKey<FormState>();
  double _foodWaste = 0;
  double _plasticWaste = 0;
  double _paperWaste = 0;
  bool _loading = false;
  String _aiSuggestion = '';

  void _generateAISuggestion() {
    final total = _foodWaste + _plasticWaste + _paperWaste;
    if (total == 0) {
      setState(() { _aiSuggestion = 'Please enter your waste data.'; });
      return;
    }
    final compostable = _foodWaste + _paperWaste;
    final percent = (compostable / total * 100).toStringAsFixed(1);
    setState(() {
      _aiSuggestion = 'You can compost $percent% of today’s waste!';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Log Your Waste'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Add Daily Waste', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 18),
              _WasteSlider(label: 'Food Waste (kg)', value: _foodWaste, onChanged: (v) => setState(() => _foodWaste = v)),
              _WasteSlider(label: 'Plastic Waste (kg)', value: _plasticWaste, onChanged: (v) => setState(() => _plasticWaste = v)),
              _WasteSlider(label: 'Paper Waste (kg)', value: _paperWaste, onChanged: (v) => setState(() => _paperWaste = v)),
              const SizedBox(height: 18),
              ElevatedButton(
                onPressed: _generateAISuggestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text('Get AI Compost Suggestion'),
              ),
              const SizedBox(height: 18),
              if (_aiSuggestion.isNotEmpty)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(_aiSuggestion, style: TextStyle(fontSize: 18, color: Colors.green.shade900)),
                ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _loading ? null : () {
                    setState(() { _loading = true; });
                    // TODO: Save waste log to Firestore
                    Future.delayed(const Duration(seconds: 1), () {
                      setState(() { _loading = false; });
                      Navigator.pop(context);
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: _loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Save Log', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WasteSlider extends StatelessWidget {
  final String label;
  final double value;
  final ValueChanged<double> onChanged;
  const _WasteSlider({required this.label, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 16)),
        Slider(
          value: value,
          min: 0,
          max: 10,
          divisions: 20,
          label: value.toStringAsFixed(1),
          onChanged: onChanged,
          activeColor: Colors.green,
        ),
      ],
    );
  }
}
