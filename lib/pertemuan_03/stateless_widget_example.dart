// ============================================
// PERTEMUAN 03 - STATELESS WIDGET
// Pemrograman Mobile - UMT
// ============================================

import 'package:flutter/material.dart';

/// StatelessWidget adalah widget yang tidak memiliki state.
/// Artinya, widget ini tidak berubah setelah dibuat.
/// Cocok untuk UI yang statis dan tidak interaktif.

class StatelessWidgetExample extends StatelessWidget {
  const StatelessWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('StatelessWidget'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul Section
            const Text(
              'Contoh StatelessWidget',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'StatelessWidget tidak memiliki state internal. '
              'Sekali dibuat, tidak bisa berubah.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // Contoh 1: Widget Kartu Profil
            const Text(
              '1. Kartu Profil (Custom Widget)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const KartuProfil(
              nama: 'Budi Santoso',
              email: 'budi@email.com',
              avatar: 'B',
            ),
            const SizedBox(height: 16),
            const KartuProfil(
              nama: 'Ani Wijaya',
              email: 'ani@email.com',
              avatar: 'A',
            ),
            const SizedBox(height: 24),

            // Contoh 2: Widget Info Item
            const Text(
              '2. Item Informasi (Reusable Widget)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const InfoItem(
              icon: Icons.school,
              label: 'Universitas',
              value: 'UMT',
            ),
            const InfoItem(
              icon: Icons.computer,
              label: 'Jurusan',
              value: 'Teknik Informatika',
            ),
            const InfoItem(
              icon: Icons.calendar_today,
              label: 'Semester',
              value: '7',
            ),
            const SizedBox(height: 24),

            // Contoh 3: Widget dengan Parameter
            const Text(
              '3. Button dengan Warna Berbeda',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                TombolWarna(warna: Colors.blue, label: 'Biru'),
                TombolWarna(warna: Colors.red, label: 'Merah'),
                TombolWarna(warna: Colors.green, label: 'Hijau'),
                TombolWarna(warna: Colors.orange, label: 'Orange'),
              ],
            ),
            const SizedBox(height: 24),

            // Code Example
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '''class KartuProfil extends StatelessWidget {
  final String nama;
  final String email;

  const KartuProfil({
    required this.nama,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(nama),
        subtitle: Text(email),
      ),
    );
  }
}''',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: Colors.greenAccent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Custom StatelessWidget: Kartu Profil
class KartuProfil extends StatelessWidget {
  final String nama;
  final String email;
  final String avatar;

  const KartuProfil({
    super.key,
    required this.nama,
    required this.email,
    required this.avatar,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blue,
          child: Text(
            avatar,
            style: const TextStyle(color: Colors.white),
          ),
        ),
        title: Text(
          nama,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(email),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}

/// Custom StatelessWidget: Info Item
class InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const InfoItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue, size: 24),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Custom StatelessWidget: Tombol Warna
class TombolWarna extends StatelessWidget {
  final Color warna;
  final String label;

  const TombolWarna({
    super.key,
    required this.warna,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Tombol $label ditekan!')),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: warna,
        foregroundColor: Colors.white,
      ),
      child: Text(label),
    );
  }
}
