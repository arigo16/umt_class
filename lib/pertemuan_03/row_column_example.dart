// ============================================
// PERTEMUAN 03 - ROW & COLUMN LAYOUT
// Pemrograman Mobile - UMT
// ============================================

import 'package:flutter/material.dart';

/// Row: Layout horizontal (children berjajar ke samping)
/// Column: Layout vertikal (children bertumpuk ke bawah)
/// Keduanya menggunakan konsep Flexbox

class RowColumnExample extends StatelessWidget {
  const RowColumnExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Row & Column'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Row & Column Layout',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Row: horizontal, Column: vertikal. '
              'Gunakan MainAxis dan CrossAxis untuk alignment.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // Contoh 1: Basic Row
            _buildSectionTitle('1. Basic Row'),
            Container(
              height: 200,
              color: Colors.grey[200],
              padding: const EdgeInsets.all(8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBox(Colors.red, 'A'),
                  _buildBox(Colors.green, 'B'),
                  _buildBox(Colors.blue, 'C'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Contoh 2: MainAxisAlignment
            _buildSectionTitle('2. MainAxisAlignment (Row)'),
            _buildMainAxisDemo(),
            const SizedBox(height: 24),

            // Contoh 3: CrossAxisAlignment
            _buildSectionTitle('3. CrossAxisAlignment (Row)'),
            _buildCrossAxisDemo(),
            const SizedBox(height: 24),

            // Contoh 4: Basic Column
            _buildSectionTitle('4. Basic Column'),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 400,
                    color: Colors.grey[200],
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildBox(Colors.red, '1'),
                        _buildBox(Colors.green, '2'),
                        _buildBox(Colors.blue, '3'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    height: 150,
                    color: Colors.grey[200],
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildBox(Colors.orange, '1'),
                        _buildBox(Colors.purple, '2'),
                        _buildBox(Colors.cyan, '3'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Contoh 5: Expanded & Flexible
            _buildSectionTitle('5. Expanded & Flexible'),
            _buildExpandedDemo(),
            const SizedBox(height: 24),

            // Contoh 6: Nested Row & Column
            _buildSectionTitle('6. Nested Row & Column'),
            _buildNestedDemo(),
            const SizedBox(height: 24),

            // Contoh 7: Practical Example - Card Layout
            _buildSectionTitle('7. Contoh Praktis - Card Layout'),
            _buildPracticalExample(),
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
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildBox(Color color, String label) {
    return Container(
      width: 50,
      height: 50,
      // margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildMainAxisDemo() {
    return Column(
      children: [
        _buildMainAxisRow('start', MainAxisAlignment.start),
        const SizedBox(height: 8),
        _buildMainAxisRow('center', MainAxisAlignment.center),
        const SizedBox(height: 8),
        _buildMainAxisRow('end', MainAxisAlignment.end),
        const SizedBox(height: 8),
        _buildMainAxisRow('spaceBetween', MainAxisAlignment.spaceBetween),
        const SizedBox(height: 8),
        _buildMainAxisRow('spaceAround', MainAxisAlignment.spaceAround),
        const SizedBox(height: 8),
        _buildMainAxisRow('spaceEvenly', MainAxisAlignment.spaceEvenly),
      ],
    );
  }

  Widget _buildMainAxisRow(String label, MainAxisAlignment alignment) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        Container(
          color: Colors.teal[50],
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisAlignment: alignment,
            children: [
              _buildSmallBox(Colors.red),
              _buildSmallBox(Colors.green),
              _buildSmallBox(Colors.blue),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSmallBox(Color color) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildCrossAxisDemo() {
    return Row(
      children: [
        Expanded(
          child: _buildCrossAxisColumn('start', CrossAxisAlignment.start),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildCrossAxisColumn('center', CrossAxisAlignment.center),
        ),
        const SizedBox(width: 8),
        Expanded(child: _buildCrossAxisColumn('end', CrossAxisAlignment.end)),
        const SizedBox(width: 8),
        Expanded(
          child: _buildCrossAxisColumn('stretch', CrossAxisAlignment.stretch),
        ),
      ],
    );
  }

  Widget _buildCrossAxisColumn(String label, CrossAxisAlignment alignment) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 10)),
        const SizedBox(height: 4),
        Container(
          height: 100,
          color: Colors.teal[50],
          child: Row(
            crossAxisAlignment: alignment,
            children: [
              Container(
                width: alignment == CrossAxisAlignment.stretch ? null : 20,
                height: 30,
                color: Colors.red,
              ),
              Container(
                width: alignment == CrossAxisAlignment.stretch ? null : 20,
                height: 50,
                color: Colors.green,
              ),
              Container(
                width: alignment == CrossAxisAlignment.stretch ? null : 20,
                height: 40,
                color: Colors.blue,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildExpandedDemo() {
    return Column(
      children: [
        const Text('Tanpa Expanded:', style: TextStyle(fontSize: 12)),
        Container(
          color: Colors.grey[200],
          padding: const EdgeInsets.all(4),
          child: Row(
            children: [
              Container(width: 60, height: 40, color: Colors.red),
              Container(width: 60, height: 40, color: Colors.green),
              Container(width: 60, height: 40, color: Colors.blue),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text('Dengan Expanded:', style: TextStyle(fontSize: 12)),
        Container(
          color: Colors.grey[200],
          padding: const EdgeInsets.all(4),
          child: Row(
            children: [
              Expanded(child: Container(height: 40, color: Colors.red)),
              Expanded(child: Container(height: 40, color: Colors.green)),
              Expanded(child: Container(height: 40, color: Colors.blue)),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Dengan Flex ratio (1:2:1):',
          style: TextStyle(fontSize: 12),
        ),
        Container(
          color: Colors.grey[200],
          padding: const EdgeInsets.all(4),
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Container(height: 40, color: Colors.red),
              ),
              Expanded(
                flex: 2,
                child: Container(height: 40, color: Colors.green),
              ),
              Expanded(
                flex: 1,
                child: Container(height: 40, color: Colors.blue),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNestedDemo() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.teal),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 60,
                  color: Colors.red[100],
                  child: const Center(child: Text('Header')),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                width: 80,
                height: 100,
                color: Colors.blue[100],
                child: const Center(child: Text('Sidebar')),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  height: 100,
                  color: Colors.green[100],
                  child: const Center(child: Text('Content')),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 40,
                  color: Colors.purple[100],
                  child: const Center(child: Text('Footer')),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPracticalExample() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Avatar
            const CircleAvatar(
              radius: 30,
              backgroundColor: Colors.teal,
              child: Text('BS', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(width: 16),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Budi Santoso',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'budi@email.com',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildChip(Icons.star, '4.9'),
                      const SizedBox(width: 8),
                      _buildChip(Icons.location_on, 'Jakarta'),
                    ],
                  ),
                ],
              ),
            ),
            // Actions
            Column(
              children: [
                IconButton(
                  icon: const Icon(Icons.message, color: Colors.teal),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.call, color: Colors.teal),
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.teal[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.teal),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.teal)),
        ],
      ),
    );
  }
}
