// ============================================
// COUNTER WIDGET (untuk Widget Test)
// Pertemuan 13 - Testing & Debugging
// ============================================
//
// Widget sederhana untuk demonstrasi widget testing.
// Menampilkan counter dengan tombol increment/decrement.

import 'package:flutter/material.dart';

class CounterWidget extends StatefulWidget {
  final int initialValue;
  final int minValue;
  final int maxValue;
  final ValueChanged<int>? onChanged;

  const CounterWidget({
    super.key,
    this.initialValue = 0,
    this.minValue = 0,
    this.maxValue = 100,
    this.onChanged,
  });

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  late int _counter;

  @override
  void initState() {
    super.initState();
    _counter = widget.initialValue;
  }

  void _increment() {
    if (_counter < widget.maxValue) {
      setState(() => _counter++);
      widget.onChanged?.call(_counter);
    }
  }

  void _decrement() {
    if (_counter > widget.minValue) {
      setState(() => _counter--);
      widget.onChanged?.call(_counter);
    }
  }

  void _reset() {
    setState(() => _counter = widget.initialValue);
    widget.onChanged?.call(_counter);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Counter',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '$_counter',
              key: const Key('counter_value'),
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Min: ${widget.minValue} | Max: ${widget.maxValue}',
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton.filled(
                  key: const Key('decrement_button'),
                  onPressed: _counter > widget.minValue ? _decrement : null,
                  icon: const Icon(Icons.remove),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                ),
                const SizedBox(width: 24),
                IconButton.outlined(
                  key: const Key('reset_button'),
                  onPressed: _reset,
                  icon: const Icon(Icons.refresh),
                ),
                const SizedBox(width: 24),
                IconButton.filled(
                  key: const Key('increment_button'),
                  onPressed: _counter < widget.maxValue ? _increment : null,
                  icon: const Icon(Icons.add),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Widget untuk input dengan validasi (untuk widget test)
class ValidatedInputWidget extends StatefulWidget {
  final String label;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onSubmit;

  const ValidatedInputWidget({
    super.key,
    required this.label,
    this.validator,
    this.onSubmit,
  });

  @override
  State<ValidatedInputWidget> createState() => _ValidatedInputWidgetState();
}

class _ValidatedInputWidgetState extends State<ValidatedInputWidget> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _errorText;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      widget.onSubmit?.call(_controller.text);
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                key: const Key('input_field'),
                controller: _controller,
                decoration: InputDecoration(
                  labelText: widget.label,
                  border: const OutlineInputBorder(),
                  errorText: _errorText,
                ),
                validator: widget.validator,
                onChanged: (value) {
                  if (_errorText != null) {
                    setState(() => _errorText = null);
                  }
                },
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                key: const Key('submit_button'),
                onPressed: _submit,
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
