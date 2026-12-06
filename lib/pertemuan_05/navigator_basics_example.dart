// ============================================
// NAVIGATOR BASICS EXAMPLE
// Pertemuan 05 - Navigasi & Route Flutter
// ============================================

import 'package:flutter/material.dart';

/// Halaman utama contoh Navigator Basics
class NavigatorBasicsPage extends StatelessWidget {
  const NavigatorBasicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Navigator Basics'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Info tentang Navigator
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.pink[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.pink[200]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.layers, color: Colors.pink[700]),
                    const SizedBox(width: 8),
                    Text(
                      'Stack-based Navigation',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.pink[700],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Flutter menggunakan konsep STACK untuk navigasi. '
                  'Screen ditumpuk seperti tumpukan kartu - screen baru '
                  'di-PUSH ke atas, dan di-POP untuk kembali.',
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // 1. Navigator.push
          _buildExampleCard(
            context,
            title: '1. Navigator.push()',
            subtitle: 'Menambah screen baru ke atas stacks',
            icon: Icons.add_circle,
            color: Colors.blue,
            onTap: () {
              // Navigator.push - cara paling dasar untuk navigasi
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SecondScreen(
                    message: 'Ini screen kedua dari push biasa',
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 12),

          // 2. Navigator.push dengan data
          _buildExampleCard(
            context,
            title: '2. Push dengan Data (Constructor)',
            subtitle: 'Mengirim data ke screen baru via constructor',
            icon: Icons.send,
            color: Colors.green,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductDetailScreen(
                    productId: 'PRD-002',
                    productName: 'iPhone 15 Pro',
                    price: 18999000,
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 12),

          // 3. Navigator.push dan terima hasil
          _buildExampleCard(
            context,
            title: '3. Push & Terima Hasil (async/await)',
            subtitle: 'Menunggu hasil dari screen yang di-pop',
            icon: Icons.swap_horiz,
            color: Colors.orange,
            onTap: () async {
              // await untuk menunggu hasil dari screen berikutnya
              final result = await Navigator.push<String>(
                context,
                MaterialPageRoute(
                  builder: (context) => const SelectionScreen(),
                ),
              );

              // Tampilkan hasil jika tidak null
              if (result != null && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Hasil yang dipilih: $result'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
          ),

          const SizedBox(height: 12),

          // 4. Navigator.pushReplacement
          _buildExampleCard(
            context,
            title: '4. pushReplacement()',
            subtitle: 'Replace screen saat ini (tidak bisa back)',
            icon: Icons.swap_horizontal_circle,
            color: Colors.purple,
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const ReplacementScreen(),
                ),
              );
            },
          ),

          const SizedBox(height: 12),

          // 5. Navigator stack operations
          _buildExampleCard(
            context,
            title: '5. Stack Operations Demo',
            subtitle: 'popUntil, canPop, maybePop',
            icon: Icons.view_list,
            color: Colors.teal,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const StackDemoScreen(level: 1),
                ),
              );
            },
          ),

          const SizedBox(height: 24),

          // Code example
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Contoh Kode:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    '// Push ke screen baru\n'
                    'Navigator.push(\n'
                    '  context,\n'
                    '  MaterialPageRoute(\n'
                    '    builder: (ctx) => DetailScreen(),\n'
                    '  ),\n'
                    ');\n\n'
                    '// Kembali ke screen sebelumnya\n'
                    'Navigator.pop(context);\n\n'
                    '// Pop dengan mengirim data\n'
                    'Navigator.pop(context, "result");',
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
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
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}

// ============================================
// SCREEN 2 - BASIC SECOND SCREEN
// ============================================

class SecondScreen extends StatelessWidget {
  final String message;

  const SecondScreen({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Second Screen'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, size: 80, color: Colors.blue),
              const SizedBox(height: 24),
              Text(
                'Contoh $message',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () {
                  // Navigator.pop untuk kembali
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back),
                label: const Text('Kembali (pop)'),
              ),
              const SizedBox(height: 16),
              Text(
                'Atau tekan tombol back di AppBar',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================
// PRODUCT DETAIL SCREEN - PASSING DATA
// ============================================

class ProductDetailScreen extends StatelessWidget {
  final String productId;
  final String productName;
  final int price;

  const ProductDetailScreen({
    super.key,
    required this.productId,
    required this.productName,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Detail'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info banner
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info, color: Colors.green),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Data diterima via constructor parameter',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Product image placeholder
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.smartphone, size: 80, color: Colors.grey),
            ),

            const SizedBox(height: 24),

            // Product info
            Text('ID: $productId', style: TextStyle(color: Colors.grey[600])),
            const SizedBox(height: 8),
            Text(
              productName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Rp ${_formatPrice(price)}',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green[700],
              ),
            ),

            const Spacer(),

            // Back button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Kembali'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatPrice(int price) {
    return price.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }
}

// ============================================
// SELECTION SCREEN - RETURNING DATA
// ============================================

class SelectionScreen extends StatelessWidget {
  const SelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final options = [
      {'name': 'Option A', 'color': Colors.red},
      {'name': 'Option B', 'color': Colors.green},
      {'name': 'Option C', 'color': Colors.blue},
      {'name': 'Option D', 'color': Colors.orange},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pilih Salah Satu'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Info banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: Colors.orange[50],
            child: const Row(
              children: [
                Icon(Icons.info, color: Colors.orange),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Pilih salah satu option. Hasil akan dikirim '
                    'kembali ke screen sebelumnya via Navigator.pop()',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          // Options
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: options.length,
              itemBuilder: (context, index) {
                final option = options[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: option['color'] as Color,
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(
                      option['name'] as String,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: const Text('Tap untuk memilih'),
                    trailing: const Icon(Icons.check_circle_outline),
                    onTap: () {
                      // Pop dengan mengirim data kembali
                      Navigator.pop(context, option['name'] as String);
                    },
                  ),
                );
              },
            ),
          ),

          // Cancel button
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  // Pop tanpa mengirim data (hasil null)
                  Navigator.pop(context);
                },
                child: const Text('Batal'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================
// REPLACEMENT SCREEN
// ============================================

class ReplacementScreen extends StatelessWidget {
  const ReplacementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Replacement Screen'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false, // Hilangkan back button
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.swap_horizontal_circle,
                size: 80,
                color: Colors.purple,
              ),
              const SizedBox(height: 24),
              const Text(
                'Screen Ini Me-replace Screen Sebelumnya',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                'Perhatikan bahwa tidak ada tombol back di AppBar '
                'karena screen sebelumnya sudah di-replace.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[600]),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () {
                  // Kembali ke home dengan pushReplacement
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NavigatorBasicsPage(),
                    ),
                  );
                },
                icon: const Icon(Icons.home),
                label: const Text('Kembali ke Home'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================
// STACK DEMO SCREEN
// ============================================

class StackDemoScreen extends StatelessWidget {
  final int level;

  const StackDemoScreen({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    final colors = [Colors.teal, Colors.indigo, Colors.amber, Colors.red];
    final color = colors[(level - 1) % colors.length];

    return Scaffold(
      appBar: AppBar(
        title: Text('Stack Level $level'),
        backgroundColor: color,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Level indicator
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Text(
                '$level',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ),

            const SizedBox(height: 24),

            Text(
              'Anda berada di level $level dari navigation stack',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 32),

            // Push another level
            if (level < 4)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => StackDemoScreen(level: level + 1),
                      ),
                    );
                  },
                  icon: const Icon(Icons.add),
                  label: Text('Push Level ${level + 1}'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),

            const SizedBox(height: 12),

            // Pop current
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Tidak bisa pop lagi!')),
                    );
                  }
                },
                icon: const Icon(Icons.arrow_back),
                label: const Text('Pop (Kembali 1 level)'),
              ),
            ),

            const SizedBox(height: 12),

            // Pop until first
            if (level > 1)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    // Pop sampai route pertama (home)
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  icon: const Icon(Icons.first_page),
                  label: const Text('Pop Until Home'),
                  style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                ),
              ),

            const SizedBox(height: 24),

            // Info
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Stack Operations:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  _buildInfoRow(
                    'Navigator.canPop()',
                    'Cek bisa pop atau tidak',
                  ),
                  _buildInfoRow('Navigator.pop()', 'Kembali 1 level'),
                  _buildInfoRow('Navigator.popUntil()', 'Pop sampai kondisi'),
                  _buildInfoRow('Navigator.maybePop()', 'Pop jika bisa'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String code, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Text(
            code,
            style: TextStyle(
              fontFamily: 'monospace',
              fontSize: 11,
              color: Colors.pink[700],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '- $desc',
              style: TextStyle(fontSize: 11, color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }
}
