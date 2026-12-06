// ============================================
// HTTP BASICS EXAMPLE
// Pertemuan 07 - REST API & JSON Parsing
// ============================================
//
// Contoh dasar HTTP request menggunakan package http.
// Demonstrasi GET, POST, PUT, DELETE methods.

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

/// Halaman utama contoh HTTP Basics
class HttpBasicsExamplePage extends StatelessWidget {
  const HttpBasicsExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HTTP Basics'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Info Card
          _buildInfoCard(),
          const SizedBox(height: 24),

          // HTTP Methods explanation
          _buildSectionTitle('HTTP Methods'),
          const SizedBox(height: 12),
          _buildHttpMethodCard(
            method: 'GET',
            color: Colors.green,
            description: 'Mengambil data dari server',
            example: 'Ambil daftar produk, detail user',
          ),
          const SizedBox(height: 8),
          _buildHttpMethodCard(
            method: 'POST',
            color: Colors.blue,
            description: 'Mengirim data baru ke server',
            example: 'Registrasi user, tambah produk baru',
          ),
          const SizedBox(height: 8),
          _buildHttpMethodCard(
            method: 'PUT',
            color: Colors.orange,
            description: 'Update data yang sudah ada',
            example: 'Edit profil, update stok produk',
          ),
          const SizedBox(height: 8),
          _buildHttpMethodCard(
            method: 'DELETE',
            color: Colors.red,
            description: 'Menghapus data dari server',
            example: 'Hapus akun, hapus item dari cart',
          ),
          const SizedBox(height: 24),

          // Interactive Demo
          _buildSectionTitle('Interactive Demo'),
          const SizedBox(height: 12),
          const _HttpDemoWidget(),
          const SizedBox(height: 24),

          // Status Codes
          _buildSectionTitle('HTTP Status Codes'),
          const SizedBox(height: 12),
          _buildStatusCodesCard(),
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
          colors: [Colors.orange.shade400, Colors.orange.shade600],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.cloud_download, color: Colors.white),
              SizedBox(width: 8),
              Text(
                'REST API',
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
            'REST (Representational State Transfer) adalah arsitektur standar '
            'untuk komunikasi client-server menggunakan HTTP protocol.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              children: [
                Icon(Icons.phone_android, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text('App', style: TextStyle(color: Colors.white)),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward, color: Colors.white70, size: 16),
                SizedBox(width: 8),
                Icon(Icons.cloud, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text('API', style: TextStyle(color: Colors.white)),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward, color: Colors.white70, size: 16),
                SizedBox(width: 8),
                Icon(Icons.storage, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text('Database', style: TextStyle(color: Colors.white)),
              ],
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
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildHttpMethodCard({
    required String method,
    required Color color,
    required String description,
    required String example,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                method,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'monospace',
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    description,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  Text(
                    example,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCodesCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatusRow('200', 'OK', Colors.green, 'Request berhasil'),
            const Divider(),
            _buildStatusRow('201', 'Created', Colors.green, 'Data berhasil dibuat'),
            const Divider(),
            _buildStatusRow('400', 'Bad Request', Colors.orange, 'Format request salah'),
            const Divider(),
            _buildStatusRow('401', 'Unauthorized', Colors.orange, 'Belum login/token expired'),
            const Divider(),
            _buildStatusRow('404', 'Not Found', Colors.orange, 'Data tidak ditemukan'),
            const Divider(),
            _buildStatusRow('500', 'Server Error', Colors.red, 'Kesalahan di server'),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusRow(String code, String name, Color color, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 50,
            padding: const EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              code,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'monospace',
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.w500)),
                Text(desc, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================
// INTERACTIVE HTTP DEMO WIDGET
// ============================================

class _HttpDemoWidget extends StatefulWidget {
  const _HttpDemoWidget();

  @override
  State<_HttpDemoWidget> createState() => _HttpDemoWidgetState();
}

class _HttpDemoWidgetState extends State<_HttpDemoWidget> {
  bool _isLoading = false;
  String _result = '';
  String _selectedMethod = 'GET';

  // Using JSONPlaceholder for demo (public API)
  final String _demoUrl = 'https://jsonplaceholder.typicode.com';

  Future<void> _makeRequest() async {
    setState(() {
      _isLoading = true;
      _result = '';
    });

    try {
      http.Response response;

      switch (_selectedMethod) {
        case 'GET':
          // GET request - ambil data
          response = await http.get(
            Uri.parse('$_demoUrl/posts/1'),
          );
          break;

        case 'POST':
          // POST request - kirim data baru
          response = await http.post(
            Uri.parse('$_demoUrl/posts'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'title': 'Contoh Post',
              'body': 'Ini adalah contoh POST request',
              'userId': 1,
            }),
          );
          break;

        case 'PUT':
          // PUT request - update data
          response = await http.put(
            Uri.parse('$_demoUrl/posts/1'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'id': 1,
              'title': 'Updated Title',
              'body': 'Updated body content',
              'userId': 1,
            }),
          );
          break;

        case 'DELETE':
          // DELETE request - hapus data
          response = await http.delete(
            Uri.parse('$_demoUrl/posts/1'),
          );
          break;

        default:
          throw Exception('Unknown method');
      }

      // Format hasil
      final statusColor = response.statusCode >= 200 && response.statusCode < 300
          ? '✅'
          : '❌';

      String formattedBody;
      try {
        final json = jsonDecode(response.body);
        formattedBody = const JsonEncoder.withIndent('  ').convert(json);
      } catch (_) {
        formattedBody = response.body;
      }

      setState(() {
        _result = '''
$statusColor Status: ${response.statusCode}

📋 Response Body:
$formattedBody
''';
      });
    } catch (e) {
      setState(() {
        _result = '❌ Error: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Coba HTTP Request',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'API: jsonplaceholder.typicode.com',
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
            const SizedBox(height: 16),

            // Method selector
            Row(
              children: [
                const Text('Method: '),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: _selectedMethod,
                  items: ['GET', 'POST', 'PUT', 'DELETE']
                      .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedMethod = value!;
                      _result = '';
                    });
                  },
                ),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: _isLoading ? null : _makeRequest,
                  icon: _isLoading
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.send),
                  label: const Text('Send'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Result
            if (_result.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SelectableText(
                  _result,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 12,
                  ),
                ),
              ),

            const SizedBox(height: 16),

            // Code snippet
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blueGrey[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blueGrey.shade200),
              ),
              child: Text(
                _getCodeSnippet(),
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getCodeSnippet() {
    switch (_selectedMethod) {
      case 'GET':
        return '''final response = await http.get(
  Uri.parse('https://api.example.com/posts/1'),
);''';
      case 'POST':
        return '''final response = await http.post(
  Uri.parse('https://api.example.com/posts'),
  headers: {'Content-Type': 'application/json'},
  body: jsonEncode({'title': 'New Post'}),
);''';
      case 'PUT':
        return '''final response = await http.put(
  Uri.parse('https://api.example.com/posts/1'),
  headers: {'Content-Type': 'application/json'},
  body: jsonEncode({'title': 'Updated'}),
);''';
      case 'DELETE':
        return '''final response = await http.delete(
  Uri.parse('https://api.example.com/posts/1'),
);''';
      default:
        return '';
    }
  }
}
