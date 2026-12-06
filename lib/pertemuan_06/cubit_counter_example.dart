// ============================================
// CUBIT COUNTER EXAMPLE
// Pertemuan 06 - State Management Flutter
// ============================================
//
// Cubit adalah versi sederhana dari Bloc.
// Tidak memerlukan Event, langsung emit State baru.
//
// Alur:
// User Action -> Cubit Method -> emit(newState) -> UI Rebuild
//
// Package: flutter_bloc

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ============================================
// COUNTER STATE
// ============================================

/// State untuk counter dengan informasi tambahan
class CounterState {
  final int count;
  final DateTime lastUpdated;

  CounterState({
    required this.count,
    DateTime? lastUpdated,
  }) : lastUpdated = lastUpdated ?? DateTime.now();

  // Factory untuk initial state
  factory CounterState.initial() => CounterState(count: 0);

  // CopyWith untuk immutability
  CounterState copyWith({int? count}) {
    return CounterState(
      count: count ?? this.count,
      lastUpdated: DateTime.now(),
    );
  }
}

// ============================================
// COUNTER CUBIT
// ============================================

/// Cubit untuk mengelola counter state
class CounterCubit extends Cubit<CounterState> {
  // Constructor dengan initial state
  CounterCubit() : super(CounterState.initial());

  // Method untuk increment
  void increment() {
    // emit() mengirim state baru ke UI
    emit(state.copyWith(count: state.count + 1));
  }

  // Method untuk decrement
  void decrement() {
    emit(state.copyWith(count: state.count - 1));
  }

  // Method untuk reset
  void reset() {
    emit(CounterState.initial());
  }

  // Method untuk set value
  void setValue(int value) {
    emit(state.copyWith(count: value));
  }

  // Method untuk increment by amount
  void incrementBy(int amount) {
    emit(state.copyWith(count: state.count + amount));
  }
}

// ============================================
// SIMPLE COUNTER CUBIT (Lebih sederhana)
// ============================================

/// Cubit sederhana dengan state int saja
class SimpleCounterCubit extends Cubit<int> {
  SimpleCounterCubit() : super(0);

  void increment() => emit(state + 1);
  void decrement() => emit(state - 1);
  void reset() => emit(0);
}

// ============================================
// MAIN PAGE
// ============================================

/// Entry point untuk Cubit Counter Example
class CubitCounterExamplePage extends StatelessWidget {
  const CubitCounterExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    // MultiBlocProvider untuk menyediakan banyak Cubit
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CounterCubit()),
        BlocProvider(create: (_) => SimpleCounterCubit()),
      ],
      child: const _CubitCounterContent(),
    );
  }
}

class _CubitCounterContent extends StatelessWidget {
  const _CubitCounterContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cubit Counter'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<CounterCubit>().reset();
              context.read<SimpleCounterCubit>().reset();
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

          // Simple Cubit example
          _SimpleCubitSection(),
          SizedBox(height: 24),

          // Complex Cubit example
          _ComplexCubitSection(),
          SizedBox(height: 24),

          // BlocListener example
          _BlocListenerSection(),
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
          colors: [Colors.teal.shade400, Colors.teal.shade600],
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
              const Icon(Icons.code, color: Colors.white),
              const SizedBox(width: 8),
              const Text(
                'Cubit Pattern',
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
            'Cubit adalah simplified version dari Bloc. '
            'Tidak memerlukan Event class, langsung panggil method dan emit state baru.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'User Action → Cubit Method → emit(state) → UI',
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
}

// ============================================
// SIMPLE CUBIT SECTION
// ============================================

class _SimpleCubitSection extends StatelessWidget {
  const _SimpleCubitSection();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Simple Cubit (State: int)',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),

            // BlocBuilder untuk menampilkan state
            Center(
              child: BlocBuilder<SimpleCounterCubit, int>(
                builder: (context, count) {
                  return Column(
                    children: [
                      Text(
                        '$count',
                        style: TextStyle(
                          fontSize: 64,
                          fontWeight: FontWeight.bold,
                          color: count >= 0 ? Colors.teal : Colors.red,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              context.read<SimpleCounterCubit>().decrement();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                            ),
                            child: const Icon(Icons.remove),
                          ),
                          const SizedBox(width: 16),
                          ElevatedButton(
                            onPressed: () {
                              context.read<SimpleCounterCubit>().increment();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                            ),
                            child: const Icon(Icons.add),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // Code snippet
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'class SimpleCounterCubit extends Cubit<int> {\n'
                '  SimpleCounterCubit() : super(0);\n'
                '  \n'
                '  void increment() => emit(state + 1);\n'
                '  void decrement() => emit(state - 1);\n'
                '}',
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
// COMPLEX CUBIT SECTION
// ============================================

class _ComplexCubitSection extends StatelessWidget {
  const _ComplexCubitSection();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Complex Cubit (State: CounterState)',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),

            // BlocBuilder dengan custom state class
            BlocBuilder<CounterCubit, CounterState>(
              builder: (context, state) {
                return Column(
                  children: [
                    // Counter display
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.teal.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.teal.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            '${state.count}',
                            style: TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: state.count >= 0 ? Colors.teal : Colors.red,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Last updated: ${_formatTime(state.lastUpdated)}',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Control buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _ActionButton(
                          label: '-5',
                          color: Colors.red,
                          onTap: () => context.read<CounterCubit>().incrementBy(-5),
                        ),
                        const SizedBox(width: 8),
                        _ActionButton(
                          label: '-1',
                          color: Colors.red[300]!,
                          onTap: () => context.read<CounterCubit>().decrement(),
                        ),
                        const SizedBox(width: 8),
                        _ActionButton(
                          label: 'Reset',
                          color: Colors.grey,
                          onTap: () => context.read<CounterCubit>().reset(),
                        ),
                        const SizedBox(width: 8),
                        _ActionButton(
                          label: '+1',
                          color: Colors.green[300]!,
                          onTap: () => context.read<CounterCubit>().increment(),
                        ),
                        const SizedBox(width: 8),
                        _ActionButton(
                          label: '+5',
                          color: Colors.green,
                          onTap: () => context.read<CounterCubit>().incrementBy(5),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 16),

            // Code snippet
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'class CounterCubit extends Cubit<CounterState> {\n'
                '  CounterCubit() : super(CounterState.initial());\n'
                '  \n'
                '  void increment() {\n'
                '    emit(state.copyWith(count: state.count + 1));\n'
                '  }\n'
                '}',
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

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}:'
        '${time.second.toString().padLeft(2, '0')}';
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
// BLOC LISTENER SECTION
// ============================================

class _BlocListenerSection extends StatelessWidget {
  const _BlocListenerSection();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'BlocListener Example',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'BlocListener untuk side effects (SnackBar, Navigation, dll)',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),

            // BlocListener wrapping BlocBuilder
            BlocListener<CounterCubit, CounterState>(
              listenWhen: (previous, current) {
                // Hanya listen ketika count berubah
                return previous.count != current.count;
              },
              listener: (context, state) {
                // Side effect: tampilkan SnackBar
                if (state.count == 10) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Selamat! Anda mencapai 10! 🎉'),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Colors.green,
                    ),
                  );
                } else if (state.count == -10) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Oops! Anda mencapai -10! 😅'),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.amber.withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  children: [
                    Icon(Icons.notifications_active,
                      color: Colors.amber[700],
                      size: 32,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Coba capai 10 atau -10 pada Complex Cubit!',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'SnackBar akan muncul sebagai side effect',
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Code snippet
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'BlocListener<CounterCubit, CounterState>(\n'
                '  listener: (context, state) {\n'
                '    if (state.count == 10) {\n'
                '      showSnackBar(...);\n'
                '    }\n'
                '  },\n'
                '  child: MyWidget(),\n'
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
// COMPARISON SECTION
// ============================================

class _ComparisonSection extends StatelessWidget {
  const _ComparisonSection();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blue[50],
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.compare_arrows, color: Colors.blue[700]),
                const SizedBox(width: 8),
                Text(
                  'Provider vs Cubit vs Bloc',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.blue[900],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Provider
            _ComparisonCard(
              title: 'Provider',
              color: Colors.purple,
              pros: ['Simple & mudah dipelajari', 'Minimal boilerplate'],
              cons: ['Kurang terstruktur untuk app besar'],
              bestFor: 'Aplikasi kecil-menengah',
            ),

            const SizedBox(height: 12),

            // Cubit
            _ComparisonCard(
              title: 'Cubit',
              color: Colors.teal,
              pros: ['Lebih terstruktur dari Provider', 'Mudah di-test'],
              cons: ['Lebih verbose dari Provider'],
              bestFor: 'Aplikasi menengah',
            ),

            const SizedBox(height: 12),

            // Bloc
            _ComparisonCard(
              title: 'Bloc',
              color: Colors.indigo,
              pros: ['Sangat terstruktur (Event + State)', 'Best testability'],
              cons: ['Banyak boilerplate', 'Learning curve tinggi'],
              bestFor: 'Aplikasi enterprise',
            ),
          ],
        ),
      ),
    );
  }
}

class _ComparisonCard extends StatelessWidget {
  final String title;
  final Color color;
  final List<String> pros;
  final List<String> cons;
  final String bestFor;

  const _ComparisonCard({
    required this.title,
    required this.color,
    required this.pros,
    required this.cons,
    required this.bestFor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                bestFor,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 11,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: pros.map((pro) => Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.add_circle, color: Colors.green, size: 14),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(pro, style: const TextStyle(fontSize: 11)),
                      ),
                    ],
                  )).toList(),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: cons.map((con) => Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.remove_circle, color: Colors.red, size: 14),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(con, style: const TextStyle(fontSize: 11)),
                      ),
                    ],
                  )).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
