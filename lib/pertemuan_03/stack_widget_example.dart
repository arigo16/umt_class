// ============================================
// PERTEMUAN 03 - STACK WIDGET
// Pemrograman Mobile - UMT
// ============================================

import 'package:flutter/material.dart';

/// Stack: Widget untuk menumpuk children satu di atas yang lain.
/// Berguna untuk overlay, badge, positioning absolut.

class StackWidgetExample extends StatelessWidget {
  const StackWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stack Widget'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Stack Widget',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Stack menumpuk widget dari bawah ke atas. '
              'Gunakan Positioned untuk mengatur posisi child.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // Contoh 1: Basic Stack
            _buildSectionTitle('1. Basic Stack'),
            _buildBasicStack(),
            const SizedBox(height: 24),

            // Contoh 2: Stack Alignment
            _buildSectionTitle('2. Stack Alignment'),
            _buildAlignmentDemo(),
            const SizedBox(height: 24),

            // Contoh 3: Positioned Widget
            _buildSectionTitle('3. Positioned Widget'),
            _buildPositionedDemo(),
            const SizedBox(height: 24),

            // Contoh 4: Overflow Badge
            _buildSectionTitle('4. Badge / Notification Icon'),
            _buildBadgeDemo(),
            const SizedBox(height: 24),

            // Contoh 5: Profile Card dengan Overlay
            _buildSectionTitle('5. Profile Card dengan Overlay'),
            _buildProfileCard(),
            const SizedBox(height: 24),

            // Contoh 6: Image dengan Text Overlay
            _buildSectionTitle('6. Image dengan Text Overlay'),
            _buildImageOverlay(),
            const SizedBox(height: 24),

            // Contoh 7: Layered Design
            _buildSectionTitle('7. Layered Design'),
            _buildLayeredDesign(),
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

  Widget _buildBasicStack() {
    return Container(
      height: 200,
      width: double.infinity,
      color: Colors.grey[200],
      child: Stack(
        children: [
          // Layer 1 (paling bawah)
          Container(
            width: 200,
            height: 200,
            color: Colors.redAccent,
            child: const Center(
              child: Text('Layer 1', style: TextStyle(color: Colors.white)),
            ),
          ),
          // Layer 2
          Container(
            width: 150,
            height: 150,
            color: Colors.green,
            child: const Center(
              child: Text('Layer 2', style: TextStyle(color: Colors.white)),
            ),
          ),
          // Layer 3 (paling atas)
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.blue,
            ),
            child: const Center(
              child: Text('Layer 3', style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlignmentDemo() {
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              const Text('topLeft', style: TextStyle(fontSize: 12)),
              _buildAlignmentBox(Alignment.topLeft),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            children: [
              const Text('center', style: TextStyle(fontSize: 12)),
              _buildAlignmentBox(Alignment.center),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            children: [
              const Text('bottomRight', style: TextStyle(fontSize: 12)),
              _buildAlignmentBox(Alignment.bottomRight),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAlignmentBox(Alignment alignment) {
    return Container(
      height: 100,
      color: Colors.indigo[50],
      child: Stack(
        alignment: alignment,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.indigo,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPositionedDemo() {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.indigo[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        children: [
          // Top Left
          Positioned(
            top: 10,
            left: 10,
            child: _buildPositionedBox(Colors.red, 'top: 10\nleft: 10'),
          ),
          // Top Right
          Positioned(
            top: 10,
            right: 10,
            child: _buildPositionedBox(Colors.green, 'top: 10\nright: 10'),
          ),
          // Bottom Left
          Positioned(
            bottom: 10,
            left: 10,
            child: _buildPositionedBox(Colors.blue, 'bottom: 10\nleft: 10'),
          ),
          // Bottom Right
          Positioned(
            bottom: 10,
            right: 10,
            child: _buildPositionedBox(Colors.orange, 'bottom: 10\nright: 10'),
          ),
          // Center (full width)
          Positioned(
            left: 80,
            right: 80,
            top: 80,
            child: Container(
              height: 40,
              color: Colors.purple,
              child: const Center(
                child: Text(
                  'left & right: 80',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPositionedBox(Color color, String label) {
    return Container(
      width: 70,
      height: 60,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white, fontSize: 10),
        ),
      ),
    );
  }

  Widget _buildBadgeDemo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildIconWithBadge(Icons.notifications, '3'),
        _buildIconWithBadge(Icons.shopping_cart, '12'),
        _buildIconWithBadge(Icons.email, '99+'),
        _buildIconWithBadge(Icons.chat, ''),
      ],
    );
  }

  Widget _buildIconWithBadge(IconData icon, String count) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.indigo[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 32, color: Colors.indigo),
        ),
        if (count.isNotEmpty)
          Positioned(
            top: -5,
            right: -5,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                count,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        if (count.isEmpty)
          Positioned(
            top: -2,
            right: -2,
            child: Container(
              width: 12,
              height: 12,
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildProfileCard() {
    return SizedBox(
      height: 200,
      child: Stack(
        children: [
          // Background
          Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo, Colors.indigo[300]!],
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
          ),
          // Card
          Positioned(
            top: 80,
            left: 16,
            right: 16,
            child: Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(100, 16, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Budi Santoso',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Software Developer',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Avatar
          Positioned(
            top: 40,
            left: 32,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
              ),
              child: const CircleAvatar(
                radius: 40,
                backgroundColor: Colors.amber,
                child: Text(
                  'BS',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageOverlay() {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[300],
      ),
      child: Stack(
        children: [
          // Placeholder image
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.blue[400]!, Colors.purple[400]!],
              ),
            ),
            child: const Center(
              child: Icon(Icons.image, size: 60, color: Colors.white54),
            ),
          ),
          // Gradient overlay
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withAlpha(179)],
              ),
            ),
          ),
          // Text content
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'NEW',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Beautiful Sunset View',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Captured at Bali, Indonesia',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          // Like button
          Positioned(
            top: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.favorite, color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLayeredDesign() {
    return SizedBox(
      height: 150,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Layer 3 (paling belakang)
          Positioned(
            top: 0,
            child: Container(
              width: 250,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.indigo[100],
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          // Layer 2
          Positioned(
            top: 20,
            child: Container(
              width: 280,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.indigo[200],
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          // Layer 1 (paling depan)
          Positioned(
            top: 40,
            child: Container(
              width: 310,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.indigo,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.indigo.withAlpha(102),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  'Layered Card Design',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
