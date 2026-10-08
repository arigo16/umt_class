// ============================================
// UMT CLASS - MOBILE PROGRAMMING EXAMPLES
// Pemrograman Mobile - Semester 7
// Universitas Muhammadiyah Tangerang
// ============================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;

// Import contoh-contoh Pertemuan 03
import 'pertemuan_03/stateless_widget_example.dart';
import 'pertemuan_03/stateful_widget_example.dart';
import 'pertemuan_03/row_column_example.dart';
import 'pertemuan_03/stack_widget_example.dart';
import 'pertemuan_03/container_padding_example.dart';

/// Main App untuk navigasi contoh-contoh materi
class UMTClassApp extends StatelessWidget {
  const UMTClassApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UMT Class - Mobile Programming',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UMT Class'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue[700]!, Colors.blue[500]!],
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pemrograman Mobile',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Semester 7 - Teknik Informatika',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Universitas Muhammadiyah Tangerang',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white60,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Info Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                color: Colors.amber[50],
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.amber),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Halaman awal (main.dart) dipertahankan sebagai contoh '
                          'default Flutter project. Pilih materi di bawah untuk '
                          'melihat contoh-contoh lainnya.',
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Pertemuan 02 - Dart Basics
            _buildSectionHeader(
              context,
              'Pertemuan 02',
              'Instalasi Flutter & Dasar Pemrograman Dart',
              Colors.purple,
              Icons.code,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Contoh Dart Basics (Console)',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'File-file di folder lib/pertemuan_02/ adalah contoh '
                        'Dart murni yang bisa dijalankan di DartPad atau terminal.',
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _buildFileChip(context, '01_variabel_tipe_data.dart'),
                          _buildFileChip(context, '02_collections.dart'),
                          _buildFileChip(context, '03_null_safety.dart'),
                          _buildFileChip(context, '04_oop_class.dart'),
                          _buildFileChip(context, '05_oop_inheritance.dart'),
                          _buildFileChip(context, '06_functions.dart'),
                          _buildFileChip(context, '07_async_await.dart'),
                        ],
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
                          'Jalankan dengan:\ndart run lib/pertemuan_02/<nama_file>.dart',
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Pertemuan 03 - Basic Widgets UI
            _buildSectionHeader(
              context,
              'Pertemuan 03',
              'Basic Widgets UI Flutter',
              Colors.teal,
              Icons.widgets,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildExampleCard(
                    context,
                    title: 'StatelessWidget',
                    subtitle: 'Widget tanpa state, UI statis',
                    icon: Icons.check_box_outline_blank,
                    color: Colors.blue,
                    onTap: () => _navigateTo(
                      context,
                      const StatelessWidgetExample(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'StatefulWidget',
                    subtitle: 'Widget dengan state, UI dinamis',
                    icon: Icons.sync,
                    color: Colors.purple,
                    onTap: () => _navigateTo(
                      context,
                      const StatefulWidgetExample(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Row & Column',
                    subtitle: 'Layout horizontal & vertikal',
                    icon: Icons.view_column,
                    color: Colors.teal,
                    onTap: () => _navigateTo(
                      context,
                      const RowColumnExample(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Stack Widget',
                    subtitle: 'Menumpuk widget (overlay)',
                    icon: Icons.layers,
                    color: Colors.indigo,
                    onTap: () => _navigateTo(
                      context,
                      const StackWidgetExample(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Container & Padding',
                    subtitle: 'Box model, decoration, styling',
                    icon: Icons.crop_square,
                    color: Colors.deepOrange,
                    onTap: () => _navigateTo(
                      context,
                      const ContainerPaddingExample(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Footer
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.grey[100],
              child: Column(
                children: [
                  const Text(
                    'Pemrograman Mobile S7 - 2026/2027',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Arigo, S.Kom., M.TI.',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title,
    String subtitle,
    Color color,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withAlpha(26),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFileChip(BuildContext context, String filename) {
    final command = 'dart run lib/pertemuan_02/$filename';
    return InkWell(
      onTap: () {
        Clipboard.setData(ClipboardData(text: command));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Copied: $command'),
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      borderRadius: BorderRadius.circular(4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.purple[50],
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: Colors.purple[200]!),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.copy, size: 12, color: Colors.purple[400]),
            const SizedBox(width: 4),
            Text(
              filename,
              style: TextStyle(
                fontSize: 11,
                fontFamily: 'monospace',
                color: Colors.purple[700],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExampleCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withAlpha(26),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey[400],
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateTo(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }
}
