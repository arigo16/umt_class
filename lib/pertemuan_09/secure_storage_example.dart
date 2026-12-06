// ============================================
// SECURE STORAGE EXAMPLE
// Pertemuan 09 - Local Persistence Flutter
// ============================================
//
// flutter_secure_storage menyimpan data terenkripsi.
// Memakai Keychain (iOS) dan Keystore (Android).
// Cocok untuk: token, password, API key, data sensitif

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageExamplePage extends StatefulWidget {
  const SecureStorageExamplePage({super.key});

  @override
  State<SecureStorageExamplePage> createState() =>
      _SecureStorageExamplePageState();
}

class _SecureStorageExamplePageState extends State<SecureStorageExamplePage> {
  final _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  // Keys
  static const _kToken = 'auth_token';
  static const _kRefreshToken = 'refresh_token';
  static const _kApiKey = 'api_key';
  static const _kPin = 'user_pin';

  // State
  String? _token;
  String? _refreshToken;
  String? _apiKey;
  String? _pin;
  bool _isLoading = true;
  bool _showToken = false;
  bool _showRefreshToken = false;
  bool _showApiKey = false;
  bool _showPin = false;

  final _tokenController = TextEditingController();
  final _refreshTokenController = TextEditingController();
  final _apiKeyController = TextEditingController();
  final _pinController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadAllData();
  }

  @override
  void dispose() {
    _tokenController.dispose();
    _refreshTokenController.dispose();
    _apiKeyController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _loadAllData() async {
    _token = await _storage.read(key: _kToken);
    _refreshToken = await _storage.read(key: _kRefreshToken);
    _apiKey = await _storage.read(key: _kApiKey);
    _pin = await _storage.read(key: _kPin);

    if (!mounted) return;
    setState(() => _isLoading = false);
  }

  Future<void> _saveToken() async {
    if (_tokenController.text.isEmpty) return;
    await _storage.write(key: _kToken, value: _tokenController.text);
    setState(() => _token = _tokenController.text);
    _tokenController.clear();
    _showSnackBar('Token tersimpan (terenkripsi)');
  }

  Future<void> _saveRefreshToken() async {
    if (_refreshTokenController.text.isEmpty) return;
    await _storage.write(key: _kRefreshToken, value: _refreshTokenController.text);
    setState(() => _refreshToken = _refreshTokenController.text);
    _refreshTokenController.clear();
    _showSnackBar('Refresh Token tersimpan');
  }

  Future<void> _saveApiKey() async {
    if (_apiKeyController.text.isEmpty) return;
    await _storage.write(key: _kApiKey, value: _apiKeyController.text);
    setState(() => _apiKey = _apiKeyController.text);
    _apiKeyController.clear();
    _showSnackBar('API Key tersimpan');
  }

  Future<void> _savePin() async {
    if (_pinController.text.isEmpty) return;
    await _storage.write(key: _kPin, value: _pinController.text);
    setState(() => _pin = _pinController.text);
    _pinController.clear();
    _showSnackBar('PIN tersimpan');
  }

  Future<void> _deleteItem(String key) async {
    await _storage.delete(key: key);
    await _loadAllData();
    _showSnackBar('Data dihapus');
  }

  Future<void> _clearAll() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Semua?'),
        content: const Text('Semua data terenkripsi akan dihapus.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    await _storage.deleteAll();
    await _loadAllData();
    _showSnackBar('Semua data dihapus');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  String _maskValue(String? value) {
    if (value == null || value.isEmpty) return '-';
    if (value.length <= 4) return '****';
    return '${value.substring(0, 4)}${'*' * (value.length - 4)}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Secure Storage'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: _clearAll,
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
                  // Warning Card
                  Card(
                    color: Colors.red[50],
                    child: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Icon(Icons.shield, color: Colors.red),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Data disimpan TERENKRIPSI menggunakan '
                              'Keychain (iOS) atau Keystore (Android). '
                              'Aman untuk token dan password.',
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Auth Token
                  _buildSecureItem(
                    title: 'Auth Token',
                    icon: Icons.vpn_key,
                    value: _token,
                    isVisible: _showToken,
                    onToggleVisibility: () =>
                        setState(() => _showToken = !_showToken),
                    controller: _tokenController,
                    onSave: _saveToken,
                    onDelete: () => _deleteItem(_kToken),
                  ),

                  const SizedBox(height: 16),

                  // Refresh Token
                  _buildSecureItem(
                    title: 'Refresh Token',
                    icon: Icons.refresh,
                    value: _refreshToken,
                    isVisible: _showRefreshToken,
                    onToggleVisibility: () =>
                        setState(() => _showRefreshToken = !_showRefreshToken),
                    controller: _refreshTokenController,
                    onSave: _saveRefreshToken,
                    onDelete: () => _deleteItem(_kRefreshToken),
                  ),

                  const SizedBox(height: 16),

                  // API Key
                  _buildSecureItem(
                    title: 'API Key',
                    icon: Icons.api,
                    value: _apiKey,
                    isVisible: _showApiKey,
                    onToggleVisibility: () =>
                        setState(() => _showApiKey = !_showApiKey),
                    controller: _apiKeyController,
                    onSave: _saveApiKey,
                    onDelete: () => _deleteItem(_kApiKey),
                  ),

                  const SizedBox(height: 16),

                  // PIN
                  _buildSecureItem(
                    title: 'User PIN',
                    icon: Icons.pin,
                    value: _pin,
                    isVisible: _showPin,
                    onToggleVisibility: () =>
                        setState(() => _showPin = !_showPin),
                    controller: _pinController,
                    onSave: _savePin,
                    onDelete: () => _deleteItem(_kPin),
                    isNumeric: true,
                  ),

                  const SizedBox(height: 24),

                  // Comparison Table
                  _buildSectionTitle('Perbandingan Storage'),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Table(
                        border: TableBorder.all(color: Colors.grey[300]!),
                        columnWidths: const {
                          0: FlexColumnWidth(2),
                          1: FlexColumnWidth(2),
                          2: FlexColumnWidth(2),
                        },
                        children: [
                          _buildTableRow(
                            ['Storage', 'Enkripsi', 'Cocok Untuk'],
                            isHeader: true,
                          ),
                          _buildTableRow([
                            'SharedPreferences',
                            'Tidak',
                            'Settings, flag',
                          ]),
                          _buildTableRow([
                            'SQLite/Hive',
                            'Tidak*',
                            'Data terstruktur',
                          ]),
                          _buildTableRow([
                            'Secure Storage',
                            'Ya ✓',
                            'Token, password',
                          ]),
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
                      '''final storage = FlutterSecureStorage();

// Simpan (otomatis terenkripsi)
await storage.write(key: 'token', value: 'jwt_xxx');
await storage.write(key: 'password', value: 'rahasia');

// Baca (otomatis terdekripsi)
final token = await storage.read(key: 'token');
final password = await storage.read(key: 'password');

// Hapus
await storage.delete(key: 'token');
await storage.deleteAll();

// Cek apakah ada
final hasToken = await storage.containsKey(key: 'token');''',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                        color: Colors.cyanAccent,
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
    );
  }

  Widget _buildSecureItem({
    required String title,
    required IconData icon,
    required String? value,
    required bool isVisible,
    required VoidCallback onToggleVisibility,
    required TextEditingController controller,
    required VoidCallback onSave,
    required VoidCallback onDelete,
    bool isNumeric = false,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.indigo),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      isVisible ? (value ?? '-') : _maskValue(value),
                      style: TextStyle(
                        fontFamily: 'monospace',
                        color: value != null ? Colors.black : Colors.grey,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(isVisible ? Icons.visibility_off : Icons.visibility),
                  onPressed: value != null ? onToggleVisibility : null,
                  tooltip: isVisible ? 'Sembunyikan' : 'Tampilkan',
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: value != null ? onDelete : null,
                  color: Colors.red,
                  tooltip: 'Hapus',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: 'Masukkan $title baru',
                      border: const OutlineInputBorder(),
                      isDense: true,
                    ),
                    obscureText: true,
                    keyboardType:
                        isNumeric ? TextInputType.number : TextInputType.text,
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: onSave,
                  style: FilledButton.styleFrom(backgroundColor: Colors.indigo),
                  child: const Text('Simpan'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  TableRow _buildTableRow(List<String> cells, {bool isHeader = false}) {
    return TableRow(
      decoration: isHeader
          ? BoxDecoration(color: Colors.indigo[50])
          : null,
      children: cells.map((cell) {
        return Padding(
          padding: const EdgeInsets.all(8),
          child: Text(
            cell,
            style: TextStyle(
              fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
              fontSize: 12,
            ),
          ),
        );
      }).toList(),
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
          color: Colors.indigo,
        ),
      ),
    );
  }
}
