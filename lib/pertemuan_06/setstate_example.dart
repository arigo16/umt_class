// ============================================
// SETSTATE EXAMPLE
// Pertemuan 06 - State Management Flutter
// ============================================
//
// setState() adalah cara paling dasar untuk mengelola state di Flutter.
// Cocok untuk state yang hanya digunakan oleh satu widget (Ephemeral State).

import 'package:flutter/material.dart';

/// Halaman utama contoh setState
class SetStateExamplePage extends StatelessWidget {
  const SetStateExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('setState Example'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Penjelasan
          _buildInfoCard(),
          const SizedBox(height: 24),

          // Contoh 1: Counter sederhana
          _buildSectionTitle('1. Counter Sederhana'),
          const SizedBox(height: 8),
          const SimpleCounterWidget(),
          const SizedBox(height: 24),

          // Contoh 2: Toggle Switch
          _buildSectionTitle('2. Toggle Switch'),
          const SizedBox(height: 8),
          const ToggleSwitchWidget(),
          const SizedBox(height: 24),

          // Contoh 3: Form dengan validation
          _buildSectionTitle('3. Form Input'),
          const SizedBox(height: 8),
          const FormInputWidget(),
          const SizedBox(height: 24),

          // Contoh 4: List Dynamic
          _buildSectionTitle('4. Dynamic List'),
          const SizedBox(height: 8),
          const DynamicListWidget(),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade400, Colors.blue.shade600],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.info_outline, color: Colors.white),
              const SizedBox(width: 8),
              const Text(
                'Ephemeral State',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'State yang hanya digunakan oleh satu widget. '
            'Contoh: current page, animation progress, selected tab.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Gunakan setState() untuk Ephemeral State',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }
}

// ============================================
// 1. SIMPLE COUNTER
// ============================================
class SimpleCounterWidget extends StatefulWidget {
  const SimpleCounterWidget({super.key});

  @override
  State<SimpleCounterWidget> createState() => _SimpleCounterWidgetState();
}

class _SimpleCounterWidgetState extends State<SimpleCounterWidget> {
  // State variable
  int _counter = 0;

  void _increment() {
    // setState() memberitahu Flutter untuk rebuild widget
    setState(() {
      _counter++;
    });
  }

  void _decrement() {
    setState(() {
      _counter--;
    });
  }

  void _reset() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Tampilan counter
            Text(
              '$_counter',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: _counter >= 0 ? Colors.blue : Colors.red,
              ),
            ),
            const SizedBox(height: 16),
            // Tombol-tombol
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _decrement,
                  icon: const Icon(Icons.remove),
                  label: const Text('-1'),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: _reset,
                  child: const Text('Reset'),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: _increment,
                  icon: const Icon(Icons.add),
                  label: const Text('+1'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Code snippet
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'setState(() { _counter++; })',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// 2. TOGGLE SWITCH
// ============================================
class ToggleSwitchWidget extends StatefulWidget {
  const ToggleSwitchWidget({super.key});

  @override
  State<ToggleSwitchWidget> createState() => _ToggleSwitchWidgetState();
}

class _ToggleSwitchWidgetState extends State<ToggleSwitchWidget> {
  bool _isDarkMode = false;
  bool _notificationsEnabled = true;
  bool _soundEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          SwitchListTile(
            title: const Text('Dark Mode'),
            subtitle: Text(_isDarkMode ? 'Aktif' : 'Nonaktif'),
            secondary: Icon(
              _isDarkMode ? Icons.dark_mode : Icons.light_mode,
              color: _isDarkMode ? Colors.indigo : Colors.orange,
            ),
            value: _isDarkMode,
            onChanged: (value) {
              setState(() {
                _isDarkMode = value;
              });
            },
          ),
          const Divider(height: 1),
          SwitchListTile(
            title: const Text('Notifications'),
            subtitle: Text(_notificationsEnabled ? 'Aktif' : 'Nonaktif'),
            secondary: Icon(
              _notificationsEnabled
                  ? Icons.notifications_active
                  : Icons.notifications_off,
              color: _notificationsEnabled ? Colors.green : Colors.grey,
            ),
            value: _notificationsEnabled,
            onChanged: (value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
          ),
          const Divider(height: 1),
          SwitchListTile(
            title: const Text('Sound'),
            subtitle: Text(_soundEnabled ? 'Aktif' : 'Nonaktif'),
            secondary: Icon(
              _soundEnabled ? Icons.volume_up : Icons.volume_off,
              color: _soundEnabled ? Colors.blue : Colors.grey,
            ),
            value: _soundEnabled,
            onChanged: (value) {
              setState(() {
                _soundEnabled = value;
              });
            },
          ),
        ],
      ),
    );
  }
}

// ============================================
// 3. FORM INPUT
// ============================================
class FormInputWidget extends StatefulWidget {
  const FormInputWidget({super.key});

  @override
  State<FormInputWidget> createState() => _FormInputWidgetState();
}

class _FormInputWidgetState extends State<FormInputWidget> {
  final _nameController = TextEditingController();
  String _greeting = '';
  int _selectedColor = 0;

  final List<Color> _colors = [
    Colors.blue,
    Colors.red,
    Colors.green,
    Colors.purple,
    Colors.orange,
  ];

  void _updateGreeting() {
    setState(() {
      if (_nameController.text.isEmpty) {
        _greeting = '';
      } else {
        _greeting = 'Halo, ${_nameController.text}! 👋';
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Masukkan nama',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: _updateGreeting,
                ),
              ),
              onSubmitted: (_) => _updateGreeting(),
            ),
            const SizedBox(height: 16),

            // Color selector
            const Text(
              'Pilih warna:',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Row(
              children: List.generate(_colors.length, (index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedColor = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: _colors[index],
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _selectedColor == index
                            ? Colors.black
                            : Colors.transparent,
                        width: 3,
                      ),
                    ),
                    child: _selectedColor == index
                        ? const Icon(Icons.check, color: Colors.white, size: 20)
                        : null,
                  ),
                );
              }),
            ),
            const SizedBox(height: 16),

            // Greeting display
            if (_greeting.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _colors[_selectedColor].withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _colors[_selectedColor].withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  _greeting,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: _colors[_selectedColor],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// 4. DYNAMIC LIST
// ============================================
class DynamicListWidget extends StatefulWidget {
  const DynamicListWidget({super.key});

  @override
  State<DynamicListWidget> createState() => _DynamicListWidgetState();
}

class _DynamicListWidgetState extends State<DynamicListWidget> {
  final List<String> _items = ['Item 1', 'Item 2', 'Item 3'];
  final _textController = TextEditingController();

  void _addItem() {
    if (_textController.text.isEmpty) return;

    setState(() {
      _items.add(_textController.text);
      _textController.clear();
    });
  }

  void _removeItem(int index) {
    setState(() {
      _items.removeAt(index);
    });
  }

  void _clearAll() {
    setState(() {
      _items.clear();
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Input field
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: const InputDecoration(
                      hintText: 'Tambah item baru...',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    onSubmitted: (_) => _addItem(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addItem,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total: ${_items.length} items',
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                TextButton.icon(
                  onPressed: _items.isEmpty ? null : _clearAll,
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: const Text('Clear All'),
                ),
              ],
            ),
            const Divider(),

            // List items
            if (_items.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Tidak ada item',
                  style: TextStyle(color: Colors.grey),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.shade100,
                      child: Text('${index + 1}'),
                    ),
                    title: Text(_items[index]),
                    trailing: IconButton(
                      icon: const Icon(Icons.close, color: Colors.red),
                      onPressed: () => _removeItem(index),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
