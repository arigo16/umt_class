// ============================================
// TABBAR NAVIGATION EXAMPLE
// Pertemuan 05 - Navigasi & Route Flutter
// ============================================

import 'package:flutter/material.dart';

/// Halaman contoh TabBar Navigation
class TabBarExamplePage extends StatelessWidget {
  const TabBarExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    // DefaultTabController mengelola state tab
    return DefaultTabController(
      // Jumlah tab
      length: 4,

      child: Scaffold(
        appBar: AppBar(
          title: const Text('TabBar Navigation'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,

          // TabBar di bagian bawah AppBar
          bottom: const TabBar(
            // Warna indicator
            indicatorColor: Colors.white,
            indicatorWeight: 3,

            // Warna label
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white60,

            // Style label
            labelStyle: TextStyle(fontWeight: FontWeight.bold),

            // Tab items
            tabs: [
              Tab(icon: Icon(Icons.all_inbox), text: 'All'),
              Tab(icon: Icon(Icons.pending), text: 'Pending'),
              Tab(icon: Icon(Icons.check_circle), text: 'Done'),
              Tab(icon: Icon(Icons.archive), text: 'Archived'),
            ],
          ),
        ),

        // TabBarView untuk content
        body: TabBarView(
          children: [
            _AllTasksTab(),
            _PendingTasksTab(),
            _DoneTasksTab(),
            _ArchivedTasksTab(),
          ],
        ),
      ),
    );
  }
}

// ============================================
// TAB CONTENT WIDGETS
// ============================================

class _AllTasksTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Info banner
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.deepPurple[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.deepPurple[200]!),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.tab, color: Colors.deepPurple[700]),
                  const SizedBox(width: 8),
                  Text(
                    'TabBar & TabBarView',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple[700],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Tab navigation di bagian atas (di bawah AppBar). '
                'Cocok untuk konten yang dikategorikan.',
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Stats
        Row(
          children: [
            _buildStatCard('Total', '12', Colors.blue),
            const SizedBox(width: 12),
            _buildStatCard('Pending', '5', Colors.orange),
            const SizedBox(width: 12),
            _buildStatCard('Done', '7', Colors.green),
          ],
        ),

        const SizedBox(height: 24),

        const Text(
          'All Tasks',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),

        // Task list
        ...List.generate(
          6,
          (index) => _buildTaskItem(
            'Task ${index + 1}',
            index % 2 == 0 ? 'Completed' : 'Pending',
            index % 2 == 0,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              style: TextStyle(color: color.withValues(alpha: 0.8)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskItem(String title, String status, bool isDone) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(
          isDone ? Icons.check_circle : Icons.radio_button_unchecked,
          color: isDone ? Colors.green : Colors.grey,
        ),
        title: Text(
          title,
          style: TextStyle(
            decoration: isDone ? TextDecoration.lineThrough : null,
            color: isDone ? Colors.grey : null,
          ),
        ),
        subtitle: Text(status),
        trailing: const Icon(Icons.more_vert),
      ),
    );
  }
}

class _PendingTasksTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          color: Colors.orange[50],
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.orange,
              child: Text('${index + 1}', style: const TextStyle(color: Colors.white)),
            ),
            title: Text('Pending Task ${index + 1}'),
            subtitle: Text('Due: ${index + 1} days'),
            trailing: IconButton(
              icon: const Icon(Icons.check, color: Colors.green),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Task ${index + 1} completed!')),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _DoneTasksTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 7,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          color: Colors.green[50],
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.green,
              child: Icon(Icons.check, color: Colors.white),
            ),
            title: Text(
              'Completed Task ${index + 1}',
              style: const TextStyle(decoration: TextDecoration.lineThrough),
            ),
            subtitle: Text('Completed ${index + 1} hours ago'),
            trailing: IconButton(
              icon: const Icon(Icons.archive, color: Colors.grey),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Task ${index + 1} archived!')),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _ArchivedTasksTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.archive, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'No Archived Tasks',
            style: TextStyle(fontSize: 18, color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            'Completed tasks will appear here\nafter being archived.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }
}

// ============================================
// SCROLLABLE TABBAR EXAMPLE
// ============================================

/// Contoh TabBar dengan banyak tab (scrollable)
class ScrollableTabBarExample extends StatelessWidget {
  const ScrollableTabBarExample({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      'All',
      'Electronics',
      'Fashion',
      'Home',
      'Sports',
      'Books',
      'Toys',
      'Beauty',
    ];

    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Scrollable TabBar'),
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          bottom: TabBar(
            isScrollable: true, // Enable scrolling
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white60,
            tabs: categories.map((cat) => Tab(text: cat)).toList(),
          ),
        ),
        body: TabBarView(
          children: categories.map((cat) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.category, size: 64, color: Colors.teal[300]),
                  const SizedBox(height: 16),
                  Text(
                    cat,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Category: $cat',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

// ============================================
// TABBAR WITH CONTROLLER EXAMPLE
// ============================================

/// Contoh TabBar dengan TabController manual
class TabBarWithControllerExample extends StatefulWidget {
  const TabBarWithControllerExample({super.key});

  @override
  State<TabBarWithControllerExample> createState() => _TabBarWithControllerExampleState();
}

class _TabBarWithControllerExampleState extends State<TabBarWithControllerExample>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    // Buat TabController manual
    _tabController = TabController(length: 3, vsync: this);

    // Listen to tab changes
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        // Tab sudah selesai berubah
        debugPrint('Tab changed to: ${_tabController.index}');
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TabBar with Controller'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Tab 1'),
            Tab(text: 'Tab 2'),
            Tab(text: 'Tab 3'),
          ],
        ),
      ),
      body: Column(
        children: [
          // Control buttons
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // Pindah ke tab sebelumnya
                    if (_tabController.index > 0) {
                      _tabController.animateTo(_tabController.index - 1);
                    }
                  },
                  child: const Text('Previous'),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Pindah ke tab berikutnya
                    if (_tabController.index < 2) {
                      _tabController.animateTo(_tabController.index + 1);
                    }
                  },
                  child: const Text('Next'),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Langsung ke tab terakhir
                    _tabController.animateTo(2);
                  },
                  child: const Text('Go to Last'),
                ),
              ],
            ),
          ),

          // Tab content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildTabContent('Tab 1', Colors.blue),
                _buildTabContent('Tab 2', Colors.green),
                _buildTabContent('Tab 3', Colors.orange),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent(String title, Color color) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.tab, size: 48, color: color),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 8),
          const Text('Dengan TabController manual'),
        ],
      ),
    );
  }
}
