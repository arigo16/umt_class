// ============================================
// DRAWER NAVIGATION EXAMPLE
// Pertemuan 05 - Navigasi & Route Flutter
// ============================================

import 'package:flutter/material.dart';

/// Halaman contoh Drawer Navigation
class DrawerNavExamplePage extends StatefulWidget {
  const DrawerNavExamplePage({super.key});

  @override
  State<DrawerNavExamplePage> createState() => _DrawerNavExamplePageState();
}

class _DrawerNavExamplePageState extends State<DrawerNavExamplePage> {
  String _currentPage = 'Home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_currentPage),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      // Drawer dari kiri (default)
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Header dengan info user
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.teal,
              ),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 40, color: Colors.teal),
              ),
              accountName: const Text(
                'John Doe',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              accountEmail: const Text('john.doe@email.com'),
              otherAccountsPictures: [
                CircleAvatar(
                  backgroundColor: Colors.teal[300],
                  child: const Text('JD'),
                ),
              ],
            ),

            // Menu items
            _buildDrawerItem(
              context,
              icon: Icons.home,
              title: 'Home',
              isSelected: _currentPage == 'Home',
              onTap: () => _selectPage('Home'),
            ),
            _buildDrawerItem(
              context,
              icon: Icons.dashboard,
              title: 'Dashboard',
              isSelected: _currentPage == 'Dashboard',
              onTap: () => _selectPage('Dashboard'),
            ),
            _buildDrawerItem(
              context,
              icon: Icons.shopping_cart,
              title: 'Orders',
              isSelected: _currentPage == 'Orders',
              onTap: () => _selectPage('Orders'),
            ),
            _buildDrawerItem(
              context,
              icon: Icons.favorite,
              title: 'Favorites',
              isSelected: _currentPage == 'Favorites',
              onTap: () => _selectPage('Favorites'),
            ),

            const Divider(),

            _buildDrawerItem(
              context,
              icon: Icons.settings,
              title: 'Settings',
              isSelected: _currentPage == 'Settings',
              onTap: () => _selectPage('Settings'),
            ),
            _buildDrawerItem(
              context,
              icon: Icons.help,
              title: 'Help & Feedback',
              isSelected: _currentPage == 'Help',
              onTap: () => _selectPage('Help'),
            ),

            const Divider(),

            _buildDrawerItem(
              context,
              icon: Icons.logout,
              title: 'Logout',
              isSelected: false,
              onTap: () {
                Navigator.pop(context); // Tutup drawer
                _showLogoutDialog(context);
              },
            ),
          ],
        ),
      ),

      // endDrawer untuk drawer dari kanan
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.orange[400],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.filter_list, size: 40, color: Colors.white),
                  SizedBox(height: 8),
                  Text(
                    'Filters',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const ListTile(
              title: Text('Sort by'),
              subtitle: Text('Newest first'),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            ),
            const ListTile(
              title: Text('Category'),
              subtitle: Text('All'),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            ),
            const ListTile(
              title: Text('Price Range'),
              subtitle: Text('Any'),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Apply Filters'),
              ),
            ),
          ],
        ),
      ),

      // Body content
      body: _buildPageContent(),

      // FAB untuk membuka endDrawer
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Scaffold.of(context).openEndDrawer();
        },
        backgroundColor: Colors.orange,
        child: const Icon(Icons.filter_list),
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? Colors.teal : null,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? Colors.teal : null,
          fontWeight: isSelected ? FontWeight.bold : null,
        ),
      ),
      selected: isSelected,
      selectedTileColor: Colors.teal.withValues(alpha: 0.1),
      onTap: onTap,
    );
  }

  void _selectPage(String page) {
    setState(() {
      _currentPage = page;
    });
    Navigator.pop(context); // Tutup drawer setelah memilih
  }

  Widget _buildPageContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Info banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.teal[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal[200]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.menu, color: Colors.teal[700]),
                    const SizedBox(width: 8),
                    Text(
                      'Drawer Navigation',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.teal[700],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Side menu yang bisa dibuka dengan swipe dari kiri '
                  'atau tap hamburger icon di AppBar.',
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.swipe_right, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      'Swipe dari kiri untuk membuka drawer',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.swipe_left, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      'Swipe dari kanan untuk endDrawer',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Current page info
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.teal.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Icon(
                  _getPageIcon(_currentPage),
                  size: 64,
                  color: Colors.teal,
                ),
                const SizedBox(height: 16),
                Text(
                  _currentPage,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Ini adalah halaman $_currentPage',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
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
                    'Scaffold(\n'
                    '  drawer: Drawer(\n'
                    '    child: ListView(\n'
                    '      children: [\n'
                    '        UserAccountsDrawerHeader(...),\n'
                    '        ListTile(...),\n'
                    '      ],\n'
                    '    ),\n'
                    '  ),\n'
                    '  endDrawer: Drawer(...), // dari kanan\n'
                    ');',
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 11,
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

  IconData _getPageIcon(String page) {
    switch (page) {
      case 'Home':
        return Icons.home;
      case 'Dashboard':
        return Icons.dashboard;
      case 'Orders':
        return Icons.shopping_cart;
      case 'Favorites':
        return Icons.favorite;
      case 'Settings':
        return Icons.settings;
      case 'Help':
        return Icons.help;
      default:
        return Icons.pages;
    }
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Apakah Anda yakin ingin logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Logged out!')),
              );
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
