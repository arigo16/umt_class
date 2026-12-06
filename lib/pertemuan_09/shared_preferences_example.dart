// ============================================
// SHARED PREFERENCES EXAMPLE
// Pertemuan 09 - Local Persistence Flutter
// ============================================
//
// SharedPreferences menyimpan data key-value bertipe primitif:
// int, double, bool, String, List<String>
// Cocok untuk: settings, preferensi user, flag login

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesExamplePage extends StatefulWidget {
  const SharedPreferencesExamplePage({super.key});

  @override
  State<SharedPreferencesExamplePage> createState() =>
      _SharedPreferencesExamplePageState();
}

class _SharedPreferencesExamplePageState
    extends State<SharedPreferencesExamplePage> {
  // Keys untuk SharedPreferences (konstanta agar tidak typo)
  static const _kUsername = 'username';
  static const _kLoginCount = 'loginCount';
  static const _kIsDarkMode = 'isDarkMode';
  static const _kFavorites = 'favorites';

  // State lokal
  String _username = '';
  int _loginCount = 0;
  bool _isDarkMode = false;
  List<String> _favorites = [];
  bool _isLoading = true;

  final _usernameController = TextEditingController();
  final _favoriteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadAllData();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _favoriteController.dispose();
    super.dispose();
  }

  /// Load semua data dari SharedPreferences
  Future<void> _loadAllData() async {
    final prefs = await SharedPreferences.getInstance();

    if (!mounted) return;

    setState(() {
      _username = prefs.getString(_kUsername) ?? '';
      _loginCount = prefs.getInt(_kLoginCount) ?? 0;
      _isDarkMode = prefs.getBool(_kIsDarkMode) ?? false;
      _favorites = prefs.getStringList(_kFavorites) ?? [];
      _usernameController.text = _username;
      _isLoading = false;
    });
  }

  /// Simpan username
  Future<void> _saveUsername() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kUsername, _usernameController.text);

    if (!mounted) return;

    setState(() {
      _username = _usernameController.text;
    });

    _showSnackBar('Username tersimpan!');
  }

  /// Increment login count
  Future<void> _incrementLoginCount() async {
    final prefs = await SharedPreferences.getInstance();
    final newCount = _loginCount + 1;
    await prefs.setInt(_kLoginCount, newCount);

    if (!mounted) return;

    setState(() {
      _loginCount = newCount;
    });
  }

  /// Toggle dark mode
  Future<void> _toggleDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kIsDarkMode, value);

    if (!mounted) return;

    setState(() {
      _isDarkMode = value;
    });
  }

  /// Tambah item ke favorites
  Future<void> _addFavorite() async {
    if (_favoriteController.text.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    final newFavorites = [..._favorites, _favoriteController.text];
    await prefs.setStringList(_kFavorites, newFavorites);

    if (!mounted) return;

    setState(() {
      _favorites = newFavorites;
      _favoriteController.clear();
    });
  }

  /// Hapus item dari favorites
  Future<void> _removeFavorite(int index) async {
    final prefs = await SharedPreferences.getInstance();
    final newFavorites = [..._favorites]..removeAt(index);
    await prefs.setStringList(_kFavorites, newFavorites);

    if (!mounted) return;

    setState(() {
      _favorites = newFavorites;
    });
  }

  /// Hapus semua data
  Future<void> _clearAllData() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Semua Data?'),
        content: const Text('Semua data akan dihapus permanen.'),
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

    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    if (!mounted) return;

    setState(() {
      _username = '';
      _loginCount = 0;
      _isDarkMode = false;
      _favorites = [];
      _usernameController.clear();
    });

    _showSnackBar('Semua data dihapus!');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SharedPreferences'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: _clearAllData,
            tooltip: 'Hapus Semua Data',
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
                    color: Colors.green[50],
                    child: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline, color: Colors.green),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'SharedPreferences menyimpan data secara persisten. '
                              'Data tetap ada meski app ditutup.',
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // String: Username
                  _buildSectionTitle('String: Username'),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tersimpan: ${_username.isEmpty ? "(kosong)" : _username}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _usernameController,
                            decoration: const InputDecoration(
                              labelText: 'Username baru',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 8),
                          FilledButton.icon(
                            onPressed: _saveUsername,
                            icon: const Icon(Icons.save),
                            label: const Text('Simpan'),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Int: Login Count
                  _buildSectionTitle('Int: Login Count'),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Login ke-$_loginCount',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          FilledButton.icon(
                            onPressed: _incrementLoginCount,
                            icon: const Icon(Icons.add),
                            label: const Text('Login'),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Bool: Dark Mode
                  _buildSectionTitle('Bool: Dark Mode'),
                  Card(
                    child: SwitchListTile(
                      title: const Text('Mode Gelap'),
                      subtitle: Text(_isDarkMode ? 'Aktif' : 'Nonaktif'),
                      value: _isDarkMode,
                      onChanged: _toggleDarkMode,
                      secondary: Icon(
                        _isDarkMode ? Icons.dark_mode : Icons.light_mode,
                        color: _isDarkMode ? Colors.amber : Colors.grey,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // List<String>: Favorites
                  _buildSectionTitle('List<String>: Favorites'),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _favoriteController,
                                  decoration: const InputDecoration(
                                    labelText: 'Tambah favorit',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              IconButton.filled(
                                onPressed: _addFavorite,
                                icon: const Icon(Icons.add),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          if (_favorites.isEmpty)
                            const Text(
                              'Belum ada favorit',
                              style: TextStyle(color: Colors.grey),
                            )
                          else
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: _favorites.asMap().entries.map((entry) {
                                return Chip(
                                  label: Text(entry.value),
                                  deleteIcon: const Icon(Icons.close, size: 18),
                                  onDeleted: () => _removeFavorite(entry.key),
                                );
                              }).toList(),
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
                      '''// Simpan data
final prefs = await SharedPreferences.getInstance();
await prefs.setString('username', 'budi');
await prefs.setInt('loginCount', 5);
await prefs.setBool('isDarkMode', true);
await prefs.setStringList('favorites', ['A', 'B']);

// Baca data (nullable, beri default)
final username = prefs.getString('username');
final count = prefs.getInt('loginCount') ?? 0;
final dark = prefs.getBool('isDarkMode') ?? false;
final favs = prefs.getStringList('favorites') ?? [];

// Hapus
await prefs.remove('username');
await prefs.clear(); // hapus semua''',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                        color: Colors.greenAccent,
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
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.green,
        ),
      ),
    );
  }
}
