// ============================================
// HIVE EXAMPLE
// Pertemuan 09 - Local Persistence Flutter
// ============================================
//
// Hive adalah database NoSQL key-value yang ringan dan cepat.
// Ditulis murni dengan Dart, tidak ada native code.
// Cocok untuk: cache, settings, data offline

import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

class HiveExamplePage extends StatefulWidget {
  const HiveExamplePage({super.key});

  @override
  State<HiveExamplePage> createState() => _HiveExamplePageState();
}

class _HiveExamplePageState extends State<HiveExamplePage> {
  Box? _settingsBox;
  Box? _todosBox;
  bool _isLoading = true;

  // Settings
  String _theme = 'light';
  String _language = 'id';
  int _fontSize = 14;

  // Todos
  List<Map<String, dynamic>> _todos = [];

  final _todoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initHive();
  }

  @override
  void dispose() {
    _todoController.dispose();
    super.dispose();
  }

  Future<void> _initHive() async {
    // Buka boxes (seperti tabel)
    _settingsBox = await Hive.openBox('settings');
    _todosBox = await Hive.openBox('todos');

    _loadSettings();
    _loadTodos();

    if (!mounted) return;
    setState(() => _isLoading = false);
  }

  void _loadSettings() {
    _theme = _settingsBox?.get('theme', defaultValue: 'light') ?? 'light';
    _language = _settingsBox?.get('language', defaultValue: 'id') ?? 'id';
    _fontSize = _settingsBox?.get('fontSize', defaultValue: 14) ?? 14;
  }

  void _loadTodos() {
    final todosData = _todosBox?.get('items', defaultValue: <dynamic>[]);
    _todos = (todosData as List<dynamic>?)
            ?.map((e) => Map<String, dynamic>.from(e as Map))
            .toList() ??
        [];
  }

  Future<void> _saveTheme(String value) async {
    await _settingsBox?.put('theme', value);
    setState(() => _theme = value);
  }

  Future<void> _saveLanguage(String value) async {
    await _settingsBox?.put('language', value);
    setState(() => _language = value);
  }

  Future<void> _saveFontSize(int value) async {
    await _settingsBox?.put('fontSize', value);
    setState(() => _fontSize = value);
  }

  Future<void> _addTodo() async {
    if (_todoController.text.isEmpty) return;

    final newTodo = {
      'id': DateTime.now().millisecondsSinceEpoch,
      'title': _todoController.text,
      'done': false,
      'createdAt': DateTime.now().toIso8601String(),
    };

    _todos.add(newTodo);
    await _todosBox?.put('items', _todos);

    _todoController.clear();
    setState(() {});
  }

  Future<void> _toggleTodo(int index) async {
    _todos[index]['done'] = !(_todos[index]['done'] as bool);
    await _todosBox?.put('items', _todos);
    setState(() {});
  }

  Future<void> _deleteTodo(int index) async {
    _todos.removeAt(index);
    await _todosBox?.put('items', _todos);
    setState(() {});
  }

  Future<void> _clearAllData() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Semua Data?'),
        content: const Text('Semua settings dan todos akan dihapus.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    await _settingsBox?.clear();
    await _todosBox?.clear();

    _loadSettings();
    _todos = [];
    setState(() {});

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Semua data dihapus!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hive Database'),
        backgroundColor: Colors.amber[700],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: _clearAllData,
            tooltip: 'Hapus Semua',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Info Card
                  Card(
                    color: Colors.amber[50],
                    child: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline, color: Colors.amber),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Hive menyimpan data dalam Box. '
                              'Sangat cepat dan ditulis murni dengan Dart.',
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Settings Section
                  _buildSectionTitle('Settings (Key-Value)'),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          // Theme
                          Row(
                            children: [
                              const Icon(Icons.palette, color: Colors.amber),
                              const SizedBox(width: 12),
                              const Expanded(child: Text('Theme')),
                              SegmentedButton<String>(
                                segments: const [
                                  ButtonSegment(
                                    value: 'light',
                                    label: Text('Light'),
                                  ),
                                  ButtonSegment(
                                    value: 'dark',
                                    label: Text('Dark'),
                                  ),
                                ],
                                selected: {_theme},
                                onSelectionChanged: (set) =>
                                    _saveTheme(set.first),
                              ),
                            ],
                          ),
                          const Divider(height: 24),

                          // Language
                          Row(
                            children: [
                              const Icon(Icons.language, color: Colors.amber),
                              const SizedBox(width: 12),
                              const Expanded(child: Text('Bahasa')),
                              DropdownButton<String>(
                                value: _language,
                                items: const [
                                  DropdownMenuItem(
                                    value: 'id',
                                    child: Text('Indonesia'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'en',
                                    child: Text('English'),
                                  ),
                                ],
                                onChanged: (val) {
                                  if (val != null) _saveLanguage(val);
                                },
                              ),
                            ],
                          ),
                          const Divider(height: 24),

                          // Font Size
                          Row(
                            children: [
                              const Icon(Icons.format_size, color: Colors.amber),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text('Font Size: $_fontSize'),
                              ),
                            ],
                          ),
                          Slider(
                            value: _fontSize.toDouble(),
                            min: 10,
                            max: 24,
                            divisions: 14,
                            label: '$_fontSize',
                            onChanged: (val) => _saveFontSize(val.round()),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Todos Section
                  _buildSectionTitle('Todos (List in Box)'),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _todoController,
                                  decoration: const InputDecoration(
                                    hintText: 'Tambah todo...',
                                    border: OutlineInputBorder(),
                                  ),
                                  onSubmitted: (_) => _addTodo(),
                                ),
                              ),
                              const SizedBox(width: 8),
                              IconButton.filled(
                                onPressed: _addTodo,
                                icon: const Icon(Icons.add),
                                style: IconButton.styleFrom(
                                  backgroundColor: Colors.amber[700],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          if (_todos.isEmpty)
                            const Padding(
                              padding: EdgeInsets.all(16),
                              child: Text(
                                'Belum ada todo',
                                style: TextStyle(color: Colors.grey),
                              ),
                            )
                          else
                            ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: _todos.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 8),
                              itemBuilder: (context, index) {
                                final todo = _todos[index];
                                final done = todo['done'] as bool;
                                return ListTile(
                                  leading: Checkbox(
                                    value: done,
                                    onChanged: (_) => _toggleTodo(index),
                                  ),
                                  title: Text(
                                    todo['title'] as String,
                                    style: TextStyle(
                                      decoration: done
                                          ? TextDecoration.lineThrough
                                          : null,
                                      color: done ? Colors.grey : null,
                                    ),
                                  ),
                                  trailing: IconButton(
                                    icon: const Icon(Icons.delete, size: 20),
                                    onPressed: () => _deleteTodo(index),
                                    color: Colors.red,
                                  ),
                                  tileColor: Colors.grey[50],
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                );
                              },
                            ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Code Example
                  _buildSectionTitle('Contoh Kode'),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const SelectableText(
                      '''// Inisialisasi (di main.dart)
await Hive.initFlutter();
await Hive.openBox('settings');

// Simpan & baca
final box = Hive.box('settings');
box.put('nama', 'Budi');
box.put('umur', 20);
box.put('hobi', ['coding', 'gaming']);

final nama = box.get('nama', defaultValue: 'Guest');
final umur = box.get('umur') ?? 0;

// Hapus
box.delete('nama');
box.clear(); // hapus semua''',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                        color: Colors.amber,
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.amber[700],
        ),
      ),
    );
  }
}
