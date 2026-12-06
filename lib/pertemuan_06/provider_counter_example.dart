// ============================================
// PROVIDER COUNTER EXAMPLE
// Pertemuan 06 - State Management Flutter
// ============================================
//
// Provider adalah state management yang direkomendasikan oleh Flutter team.
// Cocok untuk aplikasi kecil hingga menengah.
//
// Konsep utama:
// 1. ChangeNotifier - Class yang menyimpan state dan notify listeners
// 2. ChangeNotifierProvider - Menyediakan instance ke widget tree
// 3. Consumer/context.watch - Listen perubahan dan rebuild otomatis
// 4. context.read - Akses tanpa rebuild (untuk memanggil method)

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ============================================
// COUNTER PROVIDER (ChangeNotifier)
// ============================================
/// Model yang menyimpan state counter
/// Extends ChangeNotifier agar bisa notify listeners saat state berubah
class CounterProvider extends ChangeNotifier {
  // Private state
  int _count = 0;

  // Getter untuk akses dari luar
  int get count => _count;

  // Getter tambahan
  bool get isPositive => _count > 0;
  bool get isNegative => _count < 0;
  bool get isZero => _count == 0;

  // Method untuk mengubah state
  void increment() {
    _count++;
    notifyListeners(); // PENTING: Notify semua widget yang listen
  }

  void decrement() {
    _count--;
    notifyListeners();
  }

  void reset() {
    _count = 0;
    notifyListeners();
  }

  void setValue(int value) {
    _count = value;
    notifyListeners();
  }

  void incrementBy(int amount) {
    _count += amount;
    notifyListeners();
  }
}

// ============================================
// HALAMAN UTAMA - Wrapped dengan Provider
// ============================================
/// Entry point untuk contoh Provider
/// Widget ini membungkus child dengan ChangeNotifierProvider
class ProviderCounterExamplePage extends StatelessWidget {
  const ProviderCounterExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    // ChangeNotifierProvider menyediakan CounterProvider ke seluruh widget tree
    return ChangeNotifierProvider(
      // create: callback untuk membuat instance CounterProvider
      create: (context) => CounterProvider(),
      child: const _CounterPageContent(),
    );
  }
}

class _CounterPageContent extends StatelessWidget {
  const _CounterPageContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Provider Counter'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          // Contoh menggunakan context.read untuk memanggil method
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // context.read tidak rebuild widget
              context.read<CounterProvider>().reset();
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          // Info card
          _InfoCard(),
          SizedBox(height: 24),

          // Counter display dengan Consumer
          _CounterDisplayWithConsumer(),
          SizedBox(height: 16),

          // Counter display dengan context.watch
          _CounterDisplayWithWatch(),
          SizedBox(height: 24),

          // Control buttons
          _ControlButtons(),
          SizedBox(height: 24),

          // Quick increment buttons
          _QuickIncrementButtons(),
          SizedBox(height: 24),

          // Comparison section
          _ComparisonSection(),
          SizedBox(height: 32),
        ],
      ),
    );
  }
}

// ============================================
// INFO CARD
// ============================================
class _InfoCard extends StatelessWidget {
  const _InfoCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.purple.shade400, Colors.purple.shade600],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.layers, color: Colors.white),
              const SizedBox(width: 8),
              const Text(
                'Provider Pattern',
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
            'State management yang direkomendasikan Flutter team. '
            'Mudah dipelajari dan tidak butuh banyak boilerplate.',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

// ============================================
// COUNTER DISPLAY - Menggunakan Consumer
// ============================================
class _CounterDisplayWithConsumer extends StatelessWidget {
  const _CounterDisplayWithConsumer();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Menggunakan Consumer',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 16),

            // Consumer akan rebuild hanya bagian ini saat state berubah
            Consumer<CounterProvider>(
              builder: (context, counter, child) {
                return Column(
                  children: [
                    Text(
                      '${counter.count}',
                      style: TextStyle(
                        fontSize: 64,
                        fontWeight: FontWeight.bold,
                        color: counter.isNegative
                            ? Colors.red
                            : counter.isPositive
                                ? Colors.green
                                : Colors.blue,
                      ),
                    ),
                    Text(
                      counter.isZero
                          ? 'Zero'
                          : counter.isPositive
                              ? 'Positive'
                              : 'Negative',
                      style: TextStyle(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 12),

            // Code snippet
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Consumer<CounterProvider>(\n'
                '  builder: (context, counter, child) {\n'
                '    return Text(\'\${counter.count}\');\n'
                '  },\n'
                ')',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// COUNTER DISPLAY - Menggunakan context.watch
// ============================================
class _CounterDisplayWithWatch extends StatelessWidget {
  const _CounterDisplayWithWatch();

  @override
  Widget build(BuildContext context) {
    // context.watch akan listen ke perubahan dan rebuild widget ini
    final counter = context.watch<CounterProvider>();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Menggunakan context.watch',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 16),

            // Progress indicator
            SizedBox(
              width: 120,
              height: 120,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: CircularProgressIndicator(
                      value: (counter.count.abs() % 100) / 100,
                      strokeWidth: 8,
                      backgroundColor: Colors.grey[200],
                      valueColor: AlwaysStoppedAnimation(
                        counter.isNegative ? Colors.red : Colors.purple,
                      ),
                    ),
                  ),
                  Text(
                    '${counter.count}',
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Code snippet
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'final counter = context.watch<CounterProvider>();\n'
                'return Text(\'\${counter.count}\');',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// CONTROL BUTTONS
// ============================================
class _ControlButtons extends StatelessWidget {
  const _ControlButtons();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Control Buttons (context.read)',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Decrement button
                ElevatedButton.icon(
                  onPressed: () {
                    // context.read untuk memanggil method TANPA rebuild
                    context.read<CounterProvider>().decrement();
                  },
                  icon: const Icon(Icons.remove),
                  label: const Text('Decrement'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),

                // Reset button
                OutlinedButton.icon(
                  onPressed: () {
                    context.read<CounterProvider>().reset();
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                ),
                const SizedBox(width: 12),

                // Increment button
                ElevatedButton.icon(
                  onPressed: () {
                    context.read<CounterProvider>().increment();
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Increment'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Code snippet
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '// Di dalam onPressed:\n'
                'context.read<CounterProvider>().increment();',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// QUICK INCREMENT BUTTONS
// ============================================
class _QuickIncrementButtons extends StatelessWidget {
  const _QuickIncrementButtons();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Quick Actions',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _QuickButton(
                  label: '-10',
                  onTap: () =>
                      context.read<CounterProvider>().incrementBy(-10),
                  color: Colors.red,
                ),
                _QuickButton(
                  label: '-5',
                  onTap: () =>
                      context.read<CounterProvider>().incrementBy(-5),
                  color: Colors.red[300]!,
                ),
                _QuickButton(
                  label: '+5',
                  onTap: () =>
                      context.read<CounterProvider>().incrementBy(5),
                  color: Colors.green[300]!,
                ),
                _QuickButton(
                  label: '+10',
                  onTap: () =>
                      context.read<CounterProvider>().incrementBy(10),
                  color: Colors.green,
                ),
                _QuickButton(
                  label: 'Set 0',
                  onTap: () =>
                      context.read<CounterProvider>().setValue(0),
                  color: Colors.blue,
                ),
                _QuickButton(
                  label: 'Set 100',
                  onTap: () =>
                      context.read<CounterProvider>().setValue(100),
                  color: Colors.purple,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color color;

  const _QuickButton({
    required this.label,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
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
}

// ============================================
// COMPARISON SECTION - watch vs read
// ============================================
class _ComparisonSection extends StatelessWidget {
  const _ComparisonSection();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.amber[50],
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.lightbulb, color: Colors.amber[700]),
                const SizedBox(width: 8),
                Text(
                  'watch vs read',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.amber[900],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Watch
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.cyan),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.visibility, color: Colors.cyan[700], size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'context.watch<T>()',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.cyan[700],
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '• Widget akan rebuild saat state berubah\n'
                    '• Gunakan di dalam build() untuk menampilkan data\n'
                    '• Contoh: Text(\'\${counter.count}\')',
                    style: TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Read
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.teal),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.bolt, color: Colors.teal[700], size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'context.read<T>()',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.teal[700],
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '• Widget TIDAK rebuild\n'
                    '• Gunakan di event handler (onPressed, etc)\n'
                    '• Contoh: counter.increment()',
                    style: TextStyle(fontSize: 13),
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
