// ============================================
// JSON PARSING EXAMPLE
// Pertemuan 07 - REST API & JSON Parsing
// ============================================
//
// Contoh parsing JSON ke Dart objects dan sebaliknya.
// Demonstrasi fromJson, toJson, dan Model class.

import 'dart:convert';
import 'package:flutter/material.dart';

/// Halaman contoh JSON Parsing
class JsonParsingExamplePage extends StatelessWidget {
  const JsonParsingExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JSON Parsing'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Info Card
          _buildInfoCard(),
          const SizedBox(height: 24),

          // JSON Structure
          _buildSectionTitle('1. Struktur JSON'),
          const SizedBox(height: 8),
          const _JsonStructureDemo(),
          const SizedBox(height: 24),

          // Model Class
          _buildSectionTitle('2. Model Class'),
          const SizedBox(height: 8),
          const _ModelClassDemo(),
          const SizedBox(height: 24),

          // Interactive Demo
          _buildSectionTitle('3. Interactive Demo'),
          const SizedBox(height: 8),
          const _JsonParsingDemo(),
          const SizedBox(height: 24),

          // Nested JSON
          _buildSectionTitle('4. Nested JSON'),
          const SizedBox(height: 8),
          const _NestedJsonDemo(),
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
          colors: [Colors.amber.shade400, Colors.amber.shade600],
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
              Icon(Icons.code, color: Colors.white),
              SizedBox(width: 8),
              Text(
                'JSON Parsing',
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
            'JSON (JavaScript Object Notation) adalah format data yang ringan '
            'dan mudah dibaca. Di Flutter, kita parse JSON ke Dart objects '
            'menggunakan dart:convert.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              "import 'dart:convert';",
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'monospace',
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
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

// ============================================
// JSON STRUCTURE DEMO
// ============================================

class _JsonStructureDemo extends StatelessWidget {
  const _JsonStructureDemo();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // JSON Object
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'JSON Object',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          '{\n'
                          '  "id": 1,\n'
                          '  "name": "Avanza",\n'
                          '  "merk": "Toyota"\n'
                          '}',
                          style: TextStyle(fontFamily: 'monospace', fontSize: 12),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Dart: Map<String, dynamic>',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue[700],
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'JSON Array',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          '[\n'
                          '  {"id": 1, "name": "A"},\n'
                          '  {"id": 2, "name": "B"}\n'
                          ']',
                          style: TextStyle(fontFamily: 'monospace', fontSize: 12),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Dart: List<dynamic>',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue[700],
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 32),
            // Conversion functions
            const Text(
              'Fungsi Konversi',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.green.shade200),
                    ),
                    child: Column(
                      children: [
                        Icon(Icons.download, color: Colors.green[700]),
                        const SizedBox(height: 4),
                        Text(
                          'jsonDecode()',
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontWeight: FontWeight.bold,
                            color: Colors.green[700],
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'String → Map/List',
                          style: TextStyle(fontSize: 12),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.blue.shade200),
                    ),
                    child: Column(
                      children: [
                        Icon(Icons.upload, color: Colors.blue[700]),
                        const SizedBox(height: 4),
                        Text(
                          'jsonEncode()',
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[700],
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Map/List → String',
                          style: TextStyle(fontSize: 12),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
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

// ============================================
// MODEL CLASS DEMO
// ============================================

class _ModelClassDemo extends StatelessWidget {
  const _ModelClassDemo();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Contoh Model Class',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '''class Kendaraan {
  final int id;
  final String name;
  final String merk;
  final String color;

  Kendaraan({
    required this.id,
    required this.name,
    required this.merk,
    required this.color,
  });

  // Parse JSON ke Object
  factory Kendaraan.fromJson(Map<String, dynamic> json) {
    return Kendaraan(
      id: json['id'],
      name: json['name'],
      merk: json['merk'],
      color: json['color'],
    );
  }

  // Convert Object ke JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'merk': merk,
      'color': color,
    };
  }
}''',
                style: TextStyle(fontFamily: 'monospace', fontSize: 11),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.amber[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.amber.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.lightbulb, color: Colors.amber[700], size: 20),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Keuntungan Model: Type safety, autocomplete IDE, '
                      'mudah di-refactor, kode lebih readable',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// INTERACTIVE JSON PARSING DEMO
// ============================================

// Demo model class
class DemoKendaraan {
  final int id;
  final String name;
  final String merk;
  final String color;

  DemoKendaraan({
    required this.id,
    required this.name,
    required this.merk,
    required this.color,
  });

  factory DemoKendaraan.fromJson(Map<String, dynamic> json) {
    return DemoKendaraan(
      id: json['id'] as int,
      name: json['name'] as String,
      merk: json['merk'] as String,
      color: json['color'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'merk': merk,
      'color': color,
    };
  }
}

class _JsonParsingDemo extends StatefulWidget {
  const _JsonParsingDemo();

  @override
  State<_JsonParsingDemo> createState() => _JsonParsingDemoState();
}

class _JsonParsingDemoState extends State<_JsonParsingDemo> {
  final _jsonController = TextEditingController(
    text: '{\n'
        '  "id": 1,\n'
        '  "name": "Avanza",\n'
        '  "merk": "Toyota",\n'
        '  "color": "Hitam"\n'
        '}',
  );
  String _result = '';
  DemoKendaraan? _parsedObject;

  void _parseJson() {
    try {
      final jsonString = _jsonController.text;
      final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
      final kendaraan = DemoKendaraan.fromJson(jsonMap);

      setState(() {
        _parsedObject = kendaraan;
        _result = '✅ Parsing berhasil!\n\n'
            'Object Kendaraan:\n'
            '  id: ${kendaraan.id}\n'
            '  name: ${kendaraan.name}\n'
            '  merk: ${kendaraan.merk}\n'
            '  color: ${kendaraan.color}';
      });
    } catch (e) {
      setState(() {
        _parsedObject = null;
        _result = '❌ Error: $e';
      });
    }
  }

  void _convertToJson() {
    if (_parsedObject == null) {
      setState(() {
        _result = '⚠️ Parse JSON dulu sebelum convert!';
      });
      return;
    }

    final jsonMap = _parsedObject!.toJson();
    final jsonString = const JsonEncoder.withIndent('  ').convert(jsonMap);

    setState(() {
      _result = '✅ Convert to JSON:\n\n$jsonString';
    });
  }

  @override
  void dispose() {
    _jsonController.dispose();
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
            const Text(
              'Coba Parse JSON',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // JSON Input
            TextField(
              controller: _jsonController,
              maxLines: 7,
              style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
              decoration: InputDecoration(
                labelText: 'JSON String',
                border: const OutlineInputBorder(),
                filled: true,
                fillColor: Colors.grey[50],
              ),
            ),
            const SizedBox(height: 12),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _parseJson,
                    icon: const Icon(Icons.download),
                    label: const Text('fromJson()'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _convertToJson,
                    icon: const Icon(Icons.upload),
                    label: const Text('toJson()'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Result
            if (_result.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _result,
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// NESTED JSON DEMO
// ============================================

class _NestedJsonDemo extends StatelessWidget {
  const _NestedJsonDemo();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Parsing Nested JSON',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // Nested JSON example
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '''// JSON dengan nested object
{
  "code": "00",
  "message": "Success",
  "data": [
    {"id": 1, "name": "Avanza"},
    {"id": 2, "name": "Xenia"}
  ]
}''',
                style: TextStyle(fontFamily: 'monospace', fontSize: 11),
              ),
            ),
            const SizedBox(height: 16),

            // Parsing code
            const Text(
              'Cara Parsing:',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '''final body = jsonDecode(response.body);

// Ambil code dan message
final code = body['code'];
final message = body['message'];

// Parse array of objects
final List dataList = body['data'];
final kendaraanList = dataList
    .map((json) => Kendaraan.fromJson(json))
    .toList();''',
                style: TextStyle(fontFamily: 'monospace', fontSize: 11),
              ),
            ),
            const SizedBox(height: 16),

            // List parsing demo
            const _ListParsingDemo(),
          ],
        ),
      ),
    );
  }
}

class _ListParsingDemo extends StatefulWidget {
  const _ListParsingDemo();

  @override
  State<_ListParsingDemo> createState() => _ListParsingDemoState();
}

class _ListParsingDemoState extends State<_ListParsingDemo> {
  List<DemoKendaraan> _list = [];

  final String _sampleResponse = '''
{
  "code": "00",
  "message": "Success",
  "data": [
    {"id": 1, "name": "Avanza", "merk": "Toyota", "color": "Hitam"},
    {"id": 2, "name": "Xenia", "merk": "Daihatsu", "color": "Putih"},
    {"id": 3, "name": "Brio", "merk": "Honda", "color": "Merah"}
  ]
}
''';

  void _parseList() {
    final body = jsonDecode(_sampleResponse);
    final List dataList = body['data'];

    setState(() {
      _list = dataList
          .map((json) => DemoKendaraan.fromJson(json as Map<String, dynamic>))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ElevatedButton.icon(
          onPressed: _parseList,
          icon: const Icon(Icons.play_arrow),
          label: const Text('Parse List Demo'),
        ),
        const SizedBox(height: 12),
        if (_list.isNotEmpty)
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: _list.map((k) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.orange.shade100,
                    child: Text('${k.id}'),
                  ),
                  title: Text(k.name),
                  subtitle: Text('${k.merk} - ${k.color}'),
                  dense: true,
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}
