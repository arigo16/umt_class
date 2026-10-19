// ============================================
// NAMED ROUTES EXAMPLE
// Pertemuan 05 - Navigasi & Route Flutter
// ============================================

import 'package:flutter/material.dart';

// ============================================
// ROUTE CONSTANTS - Best Practice
// ============================================
// Simpan nama route dalam class konstanta untuk
// menghindari typo dan mudah di-refactor

class AppRoutes {
  static const String home = '/';
  static const String detail = '/detail';
  static const String settings = '/settings';
  static const String profile = '/profile';
  static const String product = '/product';
}

/// App dengan Named Routes
/// Ini adalah contoh lengkap aplikasi dengan named routes
class NamedRoutesApp extends StatelessWidget {
  const NamedRoutesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Named Routes Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
      ),

      // Initial route saat app dibuka
      initialRoute: AppRoutes.home,

      // Definisi semua routes
      routes: {
        AppRoutes.home: (context) => const NamedRoutesHome(),
        AppRoutes.settings: (context) => const SettingsScreen(),
        AppRoutes.profile: (context) => const ProfileScreen(),
        // AppRoutes.detail dan AppRoutes.product menggunakan onGenerateRoute
        // karena membutuhkan arguments
      },

      // Untuk route yang butuh arguments/parameter dinamis
      onGenerateRoute: (settings) {
        // Route: /detail
        if (settings.name == AppRoutes.detail) {
          final args = settings.arguments as Map<String, dynamic>?;
          return MaterialPageRoute(
            builder: (context) => DetailScreen(
              title: args?['title'] ?? 'Detail',
              description: args?['description'] ?? 'No description',
            ),
          );
        }

        // Route: /product dengan ID dari URL
        if (settings.name?.startsWith('/product/') ?? false) {
          final productId = settings.name!.split('/').last;
          return MaterialPageRoute(
            builder: (context) => ProductScreen(productId: productId),
          );
        }

        return null;
      },

      // Route untuk halaman tidak ditemukan (404)
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => NotFoundScreen(routeName: settings.name ?? ''),
        );
      },
    );
  }
}

// ============================================
// HOME SCREEN
// ============================================

class NamedRoutesHome extends StatelessWidget {
  const NamedRoutesHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Named Routes Demo'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Info banner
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
                    Icon(Icons.route, color: Colors.pink[700]),
                    const SizedBox(width: 8),
                    Text(
                      'Named Routes',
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
                  'Route yang diberi nama string sehingga bisa dipanggil '
                  'dari mana saja tanpa perlu import widget screen.',
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // 1. Basic Named Route
          _buildNavCard(
            context,
            title: '1. pushNamed() - Basic',
            subtitle: 'Navigasi ke route dengan nama',
            icon: Icons.arrow_forward,
            color: Colors.blue,
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.settings);
            },
          ),

          const SizedBox(height: 12),

          // 2. Named Route with Arguments
          _buildNavCard(
            context,
            title: '2. pushNamed() dengan Arguments',
            subtitle: 'Kirim data via arguments parameter',
            icon: Icons.send,
            color: Colors.green,
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.detail,
                arguments: {
                  'title': 'Product Info',
                  'description': 'Ini adalah deskripsi yang dikirim via arguments',
                },
              );
            },
          ),

          const SizedBox(height: 12),

          // 3. Dynamic Route (URL style)
          _buildNavCard(
            context,
            title: '3. Dynamic Route (/product/123)',
            subtitle: 'Route dengan parameter di URL',
            icon: Icons.link,
            color: Colors.orange,
            onTap: () {
              Navigator.pushNamed(context, '/product/PRD-12345');
            },
          ),

          const SizedBox(height: 12),

          // 4. pushReplacementNamed
          _buildNavCard(
            context,
            title: '4. pushReplacementNamed()',
            subtitle: 'Replace route saat ini',
            icon: Icons.swap_horizontal_circle,
            color: Colors.purple,
            onTap: () {
              Navigator.pushReplacementNamed(context, AppRoutes.profile);
            },
          ),

          const SizedBox(height: 12),

          // 5. Unknown Route (404)
          _buildNavCard(
            context,
            title: '5. Unknown Route (404)',
            subtitle: 'Route yang tidak terdaftar',
            icon: Icons.error_outline,
            color: Colors.red,
            onTap: () {
              Navigator.pushNamed(context, '/unknown-route');
            },
          ),

          const SizedBox(height: 24),

          // Code example
          _buildCodeExample(),
        ],
      ),
    );
  }

  Widget _buildNavCard(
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

  Widget _buildCodeExample() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Definisi Routes di MaterialApp:',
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
              'MaterialApp(\n'
              '  initialRoute: \'/\',\n'
              '  routes: {\n'
              '    \'/\': (ctx) => HomeScreen(),\n'
              '    \'/detail\': (ctx) => DetailScreen(),\n'
              '    \'/settings\': (ctx) => SettingsScreen(),\n'
              '  },\n'
              ');',
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================
// SETTINGS SCREEN
// ============================================

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          const ListTile(
            leading: Icon(Icons.notifications),
            title: Text('Notifications'),
            subtitle: Text('Manage notification settings'),
            trailing: Switch(value: true, onChanged: null),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.dark_mode),
            title: Text('Dark Mode'),
            subtitle: Text('Enable dark theme'),
            trailing: Switch(value: false, onChanged: null),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.language),
            title: Text('Language'),
            subtitle: Text('English'),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('About'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigasi ke detail dengan arguments
              Navigator.pushNamed(
                context,
                AppRoutes.detail,
                arguments: {
                  'title': 'About App',
                  'description': 'Named Routes Demo v1.0.0\n\n'
                      'Aplikasi contoh untuk pembelajaran '
                      'navigasi dan routing di Flutter.',
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

// ============================================
// PROFILE SCREEN
// ============================================

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.purple,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'John Doe',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text('john.doe@email.com'),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Screen ini di-push dengan pushReplacementNamed()\n'
                'Tidak ada back button karena route sebelumnya di-replace',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushReplacementNamed(context, AppRoutes.home);
              },
              icon: const Icon(Icons.home),
              label: const Text('Kembali ke Home'),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// DETAIL SCREEN - With Arguments
// ============================================

class DetailScreen extends StatelessWidget {
  final String title;
  final String description;

  const DetailScreen({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                  Text(
                    'Data diterima via ModalRoute.settings.arguments',
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              description,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// PRODUCT SCREEN - Dynamic Route
// ============================================

class ProductScreen extends StatelessWidget {
  final String productId;

  const ProductScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Detail'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.link, color: Colors.orange),
                  SizedBox(width: 8),
                  Text(
                    'Route: /product/{id}',
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Icon(Icons.inventory_2, size: 80, color: Colors.orange),
            const SizedBox(height: 16),
            Text(
              'Product ID: $productId',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'ID diambil dari URL path segment',
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Contoh penggunaan onGenerateRoute\n'
                'untuk parsing URL dinamis seperti\n'
                '/product/PRD-12345',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, fontFamily: 'monospace'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// NOT FOUND SCREEN (404)
// ============================================

class NotFoundScreen extends StatelessWidget {
  final String routeName;

  const NotFoundScreen({super.key, required this.routeName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page Not Found'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 80, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              '404',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            const Text(
              'Page Not Found',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 16),
            Text(
              'Route "$routeName" tidak ditemukan',
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.home,
                  (route) => false,
                );
              },
              icon: const Icon(Icons.home),
              label: const Text('Kembali ke Home'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// PAGE UNTUK DEMO (dipanggil dari app.dart)
// ============================================

class NamedRoutesExamplePage extends StatelessWidget {
  const NamedRoutesExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Named Routes Example'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.route, size: 80, color: Colors.pink),
              const SizedBox(height: 24),
              const Text(
                'Named Routes Demo',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'Demo ini menjalankan MaterialApp terpisah '
                'dengan konfigurasi named routes lengkap.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NamedRoutesApp(),
                    ),
                  );
                },
                icon: const Icon(Icons.play_arrow),
                label: const Text('Jalankan Demo'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
