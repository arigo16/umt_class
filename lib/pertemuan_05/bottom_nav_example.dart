// ============================================
// BOTTOM NAVIGATION BAR EXAMPLE
// Pertemuan 05 - Navigasi & Route Flutter
// ============================================

import 'package:flutter/material.dart';

/// Halaman contoh BottomNavigationBar
class BottomNavExamplePage extends StatefulWidget {
  const BottomNavExamplePage({super.key});

  @override
  State<BottomNavExamplePage> createState() => _BottomNavExamplePageState();
}

class _BottomNavExamplePageState extends State<BottomNavExamplePage> {
  // Index tab yang aktif
  int _currentIndex = 0;

  // List halaman untuk setiap tab
  final List<Widget> _pages = [
    const HomeTab(),
    const SearchTab(),
    const NotificationTab(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bottom Navigation'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      // Body menampilkan halaman sesuai index
      body: _pages[_currentIndex],

      // BottomNavigationBar
      bottomNavigationBar: BottomNavigationBar(
        // Index yang aktif
        currentIndex: _currentIndex,

        // Callback saat tab di-tap
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },

        // Type: fixed (semua label terlihat) atau shifting (animasi)
        type: BottomNavigationBarType.fixed,

        // Warna item yang dipilih
        selectedItemColor: Colors.indigo,

        // Warna item yang tidak dipilih
        unselectedItemColor: Colors.grey,

        // Tampilkan label yang tidak dipilih
        showUnselectedLabels: true,

        // Items
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_outlined),
            activeIcon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            activeIcon: Icon(Icons.notifications),
            label: 'Notifikasi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ============================================
// TAB PAGES
// ============================================

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Info banner
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.indigo[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.indigo[200]!),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.info, color: Colors.indigo[700]),
                  const SizedBox(width: 8),
                  Text(
                    'BottomNavigationBar',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo[700],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Navigasi tab di bagian bawah layar. '
                'Cocok untuk 3-5 destinasi utama dalam app.',
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Content
        const Text(
          'Home Tab',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),

        // Cards
        ...List.generate(
          5,
          (index) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.indigo[100],
                child: Text('${index + 1}'),
              ),
              title: Text('Item ${index + 1}'),
              subtitle: const Text('Tap untuk detail'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ),
        ),
      ],
    );
  }
}

class SearchTab extends StatelessWidget {
  const SearchTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Search bar
          TextField(
            decoration: InputDecoration(
              hintText: 'Cari sesuatu...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: Colors.grey[100],
            ),
          ),
          const SizedBox(height: 24),

          // Recent searches
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Pencarian Terbaru',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    'Flutter',
                    'Navigation',
                    'Routes',
                    'Widget',
                    'State Management',
                  ]
                      .map((tag) => Chip(
                            label: Text(tag),
                            onDeleted: () {},
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NotificationTab extends StatelessWidget {
  const NotificationTab({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        'title': 'Welcome!',
        'message': 'Selamat datang di aplikasi',
        'time': '2 menit lalu',
        'icon': Icons.celebration,
        'color': Colors.orange,
      },
      {
        'title': 'Update Available',
        'message': 'Versi baru tersedia',
        'time': '1 jam lalu',
        'icon': Icons.system_update,
        'color': Colors.blue,
      },
      {
        'title': 'Promo Spesial',
        'message': 'Diskon 50% untuk semua item',
        'time': '3 jam lalu',
        'icon': Icons.local_offer,
        'color': Colors.red,
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: notifications.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Text(
              'Notifikasi',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          );
        }

        final notif = notifications[index - 1];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: (notif['color'] as Color).withValues(alpha: 0.2),
              child: Icon(notif['icon'] as IconData, color: notif['color'] as Color),
            ),
            title: Text(notif['title'] as String),
            subtitle: Text(notif['message'] as String),
            trailing: Text(
              notif['time'] as String,
              style: TextStyle(color: Colors.grey[500], fontSize: 12),
            ),
          ),
        );
      },
    );
  }
}

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 24),
          // Avatar
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.indigo,
            child: Icon(Icons.person, size: 50, color: Colors.white),
          ),
          const SizedBox(height: 16),
          const Text(
            'John Doe',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const Text('john.doe@email.com'),

          const SizedBox(height: 32),

          // Menu items
          _buildProfileMenuItem(Icons.edit, 'Edit Profile'),
          _buildProfileMenuItem(Icons.settings, 'Settings'),
          _buildProfileMenuItem(Icons.help, 'Help & Support'),
          _buildProfileMenuItem(Icons.info, 'About'),
          _buildProfileMenuItem(Icons.logout, 'Logout', isDestructive: true),
        ],
      ),
    );
  }

  Widget _buildProfileMenuItem(IconData icon, String title, {bool isDestructive = false}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: isDestructive ? Colors.red : null),
        title: Text(
          title,
          style: TextStyle(color: isDestructive ? Colors.red : null),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
