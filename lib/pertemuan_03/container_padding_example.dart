// ============================================
// PERTEMUAN 03 - CONTAINER & PADDING
// Pemrograman Mobile - UMT
// ============================================

import 'package:flutter/material.dart';

/// Container: Widget serbaguna untuk styling (background, border, padding, dll)
/// Padding: Widget khusus untuk memberikan padding pada child

class ContainerPaddingExample extends StatelessWidget {
  const ContainerPaddingExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Container & Padding'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Container & Padding',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Container adalah widget serbaguna untuk styling. '
              'Padding hanya untuk memberikan ruang di sekitar child.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // Contoh 1: Basic Container
            _buildSectionTitle('1. Basic Container'),
            _buildBasicContainer(),
            const SizedBox(height: 24),

            // Contoh 2: Container dengan Decoration
            _buildSectionTitle('2. Container Decoration'),
            _buildDecorationDemo(),
            const SizedBox(height: 24),

            // Contoh 3: Padding Widget
            _buildSectionTitle('3. Padding Widget'),
            _buildPaddingDemo(),
            const SizedBox(height: 24),

            // Contoh 4: Margin vs Padding
            _buildSectionTitle('4. Margin vs Padding'),
            _buildMarginPaddingDemo(),
            const SizedBox(height: 24),

            // Contoh 5: BorderRadius
            _buildSectionTitle('5. BorderRadius'),
            _buildBorderRadiusDemo(),
            const SizedBox(height: 24),

            // Contoh 6: BoxShadow
            _buildSectionTitle('6. BoxShadow'),
            _buildBoxShadowDemo(),
            const SizedBox(height: 24),

            // Contoh 7: Gradient
            _buildSectionTitle('7. Gradient'),
            _buildGradientDemo(),
            const SizedBox(height: 24),

            // Contoh 8: Transform
            _buildSectionTitle('8. Transform'),
            _buildTransformDemo(),
            const SizedBox(height: 24),

            // Contoh 9: Practical Example
            _buildSectionTitle('9. Contoh Praktis - Product Card'),
            _buildProductCard(),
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

  Widget _buildBasicContainer() {
    return Column(
      children: [
        // Container dengan size
        Container(
          width: 200,
          height: 100,
          color: Colors.deepOrange,
          child: const Center(
            child: Text(
              'width: 200\nheight: 100',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 8),
        // Container expand
        Container(
          width: double.infinity,
          height: 60,
          color: Colors.deepOrange[200],
          child: const Center(
            child: Text('width: double.infinity'),
          ),
        ),
      ],
    );
  }

  Widget _buildDecorationDemo() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        // Color only
        Container(
          width: 80,
          height: 80,
          decoration: const BoxDecoration(
            color: Colors.deepOrange,
          ),
          child: const Center(
            child: Text('color', style: TextStyle(color: Colors.white, fontSize: 12)),
          ),
        ),
        // With border
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.deepOrange, width: 3),
          ),
          child: const Center(
            child: Text('border', style: TextStyle(fontSize: 12)),
          ),
        ),
        // Rounded
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.deepOrange,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Center(
            child: Text('rounded', style: TextStyle(color: Colors.white, fontSize: 12)),
          ),
        ),
        // Circle
        Container(
          width: 80,
          height: 80,
          decoration: const BoxDecoration(
            color: Colors.deepOrange,
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: Text('circle', style: TextStyle(color: Colors.white, fontSize: 12)),
          ),
        ),
      ],
    );
  }

  Widget _buildPaddingDemo() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  const Text('EdgeInsets.all(16)', style: TextStyle(fontSize: 12)),
                  Container(
                    color: Colors.deepOrange[100],
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Container(color: Colors.deepOrange, height: 40),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                children: [
                  const Text('symmetric(h:24, v:8)', style: TextStyle(fontSize: 12)),
                  Container(
                    color: Colors.deepOrange[100],
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                      child: Container(color: Colors.deepOrange, height: 40),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  const Text('only(left: 32)', style: TextStyle(fontSize: 12)),
                  Container(
                    color: Colors.deepOrange[100],
                    child: Padding(
                      padding: const EdgeInsets.only(left: 32),
                      child: Container(color: Colors.deepOrange, height: 40),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                children: [
                  const Text('fromLTRB(8,16,24,32)', style: TextStyle(fontSize: 12)),
                  Container(
                    color: Colors.deepOrange[100],
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(8, 16, 24, 32),
                      child: Container(color: Colors.deepOrange, height: 40),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMarginPaddingDemo() {
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              const Text('Margin', style: TextStyle(fontWeight: FontWeight.bold)),
              const Text('Ruang di LUAR', style: TextStyle(fontSize: 12)),
              const SizedBox(height: 8),
              Container(
                color: Colors.grey[300],
                child: Container(
                  margin: const EdgeInsets.all(16),
                  width: 80,
                  height: 80,
                  color: Colors.deepOrange,
                  child: const Center(
                    child: Text('Box', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            children: [
              const Text('Padding', style: TextStyle(fontWeight: FontWeight.bold)),
              const Text('Ruang di DALAM', style: TextStyle(fontSize: 12)),
              const SizedBox(height: 8),
              Container(
                color: Colors.grey[300],
                child: Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.deepOrange,
                  child: Container(
                    width: 80,
                    height: 80,
                    color: Colors.white,
                    child: const Center(child: Text('Box')),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBorderRadiusDemo() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _buildRadiusBox('circular(8)', BorderRadius.circular(8)),
        _buildRadiusBox('circular(24)', BorderRadius.circular(24)),
        _buildRadiusBox(
          'only topLeft',
          const BorderRadius.only(topLeft: Radius.circular(24)),
        ),
        _buildRadiusBox(
          'vertical top',
          const BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ],
    );
  }

  Widget _buildRadiusBox(String label, BorderRadius radius) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.deepOrange,
        borderRadius: radius,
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

  Widget _buildBoxShadowDemo() {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(51),
                blurRadius: 10,
              ),
            ],
          ),
          child: const Center(child: Text('Soft', style: TextStyle(fontSize: 12))),
        ),
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(77),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Center(child: Text('Elevated', style: TextStyle(fontSize: 12))),
        ),
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: Colors.deepOrange,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.deepOrange.withAlpha(128),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Center(
            child: Text('Colored', style: TextStyle(fontSize: 12, color: Colors.white)),
          ),
        ),
      ],
    );
  }

  Widget _buildGradientDemo() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: const LinearGradient(
              colors: [Colors.deepOrange, Colors.yellow],
            ),
          ),
          child: const Center(
            child: Text('Linear', style: TextStyle(color: Colors.white, fontSize: 12)),
          ),
        ),
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.blue, Colors.purple],
            ),
          ),
          child: const Center(
            child: Text('Vertical', style: TextStyle(color: Colors.white, fontSize: 12)),
          ),
        ),
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: RadialGradient(
              colors: [Colors.yellow, Colors.deepOrange[800]!],
            ),
          ),
          child: const Center(
            child: Text('Radial', style: TextStyle(color: Colors.white, fontSize: 12)),
          ),
        ),
      ],
    );
  }

  Widget _buildTransformDemo() {
    return Wrap(
      spacing: 24,
      runSpacing: 16,
      children: [
        Column(
          children: [
            Transform.rotate(
              angle: 0.3,
              child: Container(
                width: 60,
                height: 60,
                color: Colors.deepOrange,
              ),
            ),
            const SizedBox(height: 8),
            const Text('rotate', style: TextStyle(fontSize: 12)),
          ],
        ),
        Column(
          children: [
            Transform.scale(
              scale: 0.8,
              child: Container(
                width: 60,
                height: 60,
                color: Colors.deepOrange,
              ),
            ),
            const SizedBox(height: 8),
            const Text('scale', style: TextStyle(fontSize: 12)),
          ],
        ),
        Column(
          children: [
            Transform.translate(
              offset: const Offset(10, -10),
              child: Container(
                width: 60,
                height: 60,
                color: Colors.deepOrange,
              ),
            ),
            const SizedBox(height: 8),
            const Text('translate', style: TextStyle(fontSize: 12)),
          ],
        ),
      ],
    );
  }

  Widget _buildProductCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(26),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image placeholder
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              gradient: LinearGradient(
                colors: [Colors.deepOrange[300]!, Colors.deepOrange[600]!],
              ),
            ),
            child: const Center(
              child: Icon(Icons.shopping_bag, size: 60, color: Colors.white54),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green[100],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'In Stock',
                        style: TextStyle(
                          color: Colors.green[800],
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.red[100],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '-20%',
                        style: TextStyle(
                          color: Colors.red[800],
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Premium Wireless Headphones',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'High quality sound with noise cancellation',
                  style: TextStyle(color: Colors.grey[600]),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text(
                      'Rp 800.000',
                      style: TextStyle(
                        color: Colors.grey[500],
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Rp 640.000',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepOrange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('Add to Cart'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
