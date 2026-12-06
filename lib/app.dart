// ============================================
// UMT CLASS - MOBILE PROGRAMMING EXAMPLES
// Pemrograman Mobile - Semester 7
// Universitas Muhammadiyah Tangerang
// ============================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;

// Import contoh-contoh Pertemuan 03
import 'pertemuan_03/stateless_widget_example.dart';
import 'pertemuan_03/stateful_widget_example.dart';
import 'pertemuan_03/row_column_example.dart';
import 'pertemuan_03/stack_widget_example.dart';
import 'pertemuan_03/container_padding_example.dart';

// Import contoh-contoh Pertemuan 04
import 'pertemuan_04/listview_example.dart';
import 'pertemuan_04/gridview_example.dart';
import 'pertemuan_04/custom_card_example.dart';
import 'pertemuan_04/responsive_layout_example.dart';

// Import contoh-contoh Pertemuan 05
import 'pertemuan_05/navigator_basics_example.dart';
import 'pertemuan_05/named_routes_example.dart';
import 'pertemuan_05/bottom_nav_example.dart';
import 'pertemuan_05/drawer_nav_example.dart';
import 'pertemuan_05/tabbar_example.dart';

// Import contoh-contoh Pertemuan 06
import 'pertemuan_06/setstate_example.dart';
import 'pertemuan_06/provider_counter_example.dart';
import 'pertemuan_06/provider_shopping_cart_example.dart';
import 'pertemuan_06/cubit_counter_example.dart';

// Import contoh-contoh Pertemuan 07
import 'pertemuan_07/http_basics_example.dart';
import 'pertemuan_07/json_parsing_example.dart';
import 'pertemuan_07/futurebuilder_example.dart';
import 'pertemuan_07/crud_api_example.dart';

// Import contoh-contoh Pertemuan 09 - Local Persistence
import 'pertemuan_09/shared_preferences_example.dart';
import 'pertemuan_09/sqflite_example.dart';
import 'pertemuan_09/hive_example.dart';
import 'pertemuan_09/secure_storage_example.dart';

// Import contoh-contoh Pertemuan 10 - Firebase Auth
import 'pertemuan_10/firebase_auth_example.dart';

// Import contoh-contoh Pertemuan 11 - Cloud Firestore
import 'pertemuan_11/firestore_example.dart';

// Import contoh-contoh Pertemuan 12 - Hardware Access
import 'pertemuan_12/camera_example.dart';
import 'pertemuan_12/location_example.dart';
import 'pertemuan_12/share_example.dart';

// Import contoh-contoh Pertemuan 13 - Testing
import 'pertemuan_13/testing_example.dart';

/// Main App untuk navigasi contoh-contoh materi
class UMTClassApp extends StatelessWidget {
  const UMTClassApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UMT Class - Mobile Programming',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UMT Class'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue[700]!, Colors.blue[500]!],
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pemrograman Mobile',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Semester 7 - Teknik Informatika',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Universitas Muhammadiyah Tangerang',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white60,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Info Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                color: Colors.amber[50],
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.amber),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Halaman awal (main.dart) dipertahankan sebagai contoh '
                          'default Flutter project. Pilih materi di bawah untuk '
                          'melihat contoh-contoh lainnya.',
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Pertemuan 02 - Dart Basics
            _buildSectionHeader(
              context,
              'Pertemuan 02',
              'Instalasi Flutter & Dasar Pemrograman Dart',
              Colors.purple,
              Icons.code,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Contoh Dart Basics (Console)',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'File-file di folder lib/pertemuan_02/ adalah contoh '
                        'Dart murni yang bisa dijalankan di DartPad atau terminal.',
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _buildFileChip(context, '01_variabel_tipe_data.dart'),
                          _buildFileChip(context, '02_collections.dart'),
                          _buildFileChip(context, '03_null_safety.dart'),
                          _buildFileChip(context, '04_oop_class.dart'),
                          _buildFileChip(context, '05_oop_inheritance.dart'),
                          _buildFileChip(context, '06_functions.dart'),
                          _buildFileChip(context, '07_async_await.dart'),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'Jalankan dengan:\ndart run lib/pertemuan_02/<nama_file>.dart',
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Pertemuan 03 - Basic Widgets UI
            _buildSectionHeader(
              context,
              'Pertemuan 03',
              'Basic Widgets UI Flutter',
              Colors.teal,
              Icons.widgets,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildExampleCard(
                    context,
                    title: 'StatelessWidget',
                    subtitle: 'Widget tanpa state, UI statis',
                    icon: Icons.check_box_outline_blank,
                    color: Colors.blue,
                    onTap: () => _navigateTo(
                      context,
                      const StatelessWidgetExample(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'StatefulWidget',
                    subtitle: 'Widget dengan state, UI dinamis',
                    icon: Icons.sync,
                    color: Colors.purple,
                    onTap: () => _navigateTo(
                      context,
                      const StatefulWidgetExample(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Row & Column',
                    subtitle: 'Layout horizontal & vertikal',
                    icon: Icons.view_column,
                    color: Colors.teal,
                    onTap: () => _navigateTo(
                      context,
                      const RowColumnExample(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Stack Widget',
                    subtitle: 'Menumpuk widget (overlay)',
                    icon: Icons.layers,
                    color: Colors.indigo,
                    onTap: () => _navigateTo(
                      context,
                      const StackWidgetExample(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Container & Padding',
                    subtitle: 'Box model, decoration, styling',
                    icon: Icons.crop_square,
                    color: Colors.deepOrange,
                    onTap: () => _navigateTo(
                      context,
                      const ContainerPaddingExample(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Pertemuan 04 - Complex Layouts
            _buildSectionHeader(
              context,
              'Pertemuan 04',
              'Complex Layouts Flutter',
              Colors.orange,
              Icons.dashboard,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildExampleCard(
                    context,
                    title: 'ListView',
                    subtitle: 'Scrollable list (basic, builder, separated)',
                    icon: Icons.list,
                    color: Colors.blue,
                    onTap: () => _navigateTo(
                      context,
                      const ListViewExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'GridView',
                    subtitle: 'Grid layout 2D (count, extent, builder)',
                    icon: Icons.grid_view,
                    color: Colors.pink,
                    onTap: () => _navigateTo(
                      context,
                      const GridViewExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Custom Card Design',
                    subtitle: 'Card styling, InkWell, interactivity',
                    icon: Icons.credit_card,
                    color: Colors.amber,
                    onTap: () => _navigateTo(
                      context,
                      const CustomCardExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Responsive Layout',
                    subtitle: 'MediaQuery, LayoutBuilder, breakpoints',
                    icon: Icons.devices,
                    color: Colors.teal,
                    onTap: () => _navigateTo(
                      context,
                      const ResponsiveLayoutExamplePage(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Pertemuan 05 - Navigasi & Route
            _buildSectionHeader(
              context,
              'Pertemuan 05',
              'Navigasi & Route Flutter',
              Colors.pink,
              Icons.route,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildExampleCard(
                    context,
                    title: 'Navigator Basics',
                    subtitle: 'push, pop, passing & returning data',
                    icon: Icons.swap_horiz,
                    color: Colors.blue,
                    onTap: () => _navigateTo(
                      context,
                      const NavigatorBasicsPage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Named Routes',
                    subtitle: 'Route dengan nama, arguments, onGenerateRoute',
                    icon: Icons.route,
                    color: Colors.pink,
                    onTap: () => _navigateTo(
                      context,
                      const NamedRoutesExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Bottom Navigation',
                    subtitle: 'BottomNavigationBar dengan multiple tabs',
                    icon: Icons.view_compact,
                    color: Colors.indigo,
                    onTap: () => _navigateTo(
                      context,
                      const BottomNavExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Drawer Navigation',
                    subtitle: 'Side menu dengan Drawer & endDrawer',
                    icon: Icons.menu,
                    color: Colors.teal,
                    onTap: () => _navigateTo(
                      context,
                      const DrawerNavExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'TabBar Navigation',
                    subtitle: 'TabBar, TabBarView, DefaultTabController',
                    icon: Icons.tab,
                    color: Colors.deepPurple,
                    onTap: () => _navigateTo(
                      context,
                      const TabBarExamplePage(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Pertemuan 06 - State Management
            _buildSectionHeader(
              context,
              'Pertemuan 06',
              'State Management Flutter',
              Colors.cyan,
              Icons.layers,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildExampleCard(
                    context,
                    title: 'setState Example',
                    subtitle: 'Ephemeral state untuk satu widget',
                    icon: Icons.refresh,
                    color: Colors.blue,
                    onTap: () => _navigateTo(
                      context,
                      const SetStateExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Provider Counter',
                    subtitle: 'ChangeNotifier, Consumer, watch vs read',
                    icon: Icons.add_circle_outline,
                    color: Colors.purple,
                    onTap: () => _navigateTo(
                      context,
                      const ProviderCounterExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Provider Shopping Cart',
                    subtitle: 'MultiProvider, real-world example',
                    icon: Icons.shopping_cart,
                    color: Colors.indigo,
                    onTap: () => _navigateTo(
                      context,
                      const ProviderShoppingCartExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Cubit Counter',
                    subtitle: 'Bloc pattern simplified, BlocBuilder',
                    icon: Icons.code,
                    color: Colors.teal,
                    onTap: () => _navigateTo(
                      context,
                      const CubitCounterExamplePage(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Pertemuan 07 - REST API & JSON
            _buildSectionHeader(
              context,
              'Pertemuan 07',
              'REST API & JSON Parsing',
              Colors.orange,
              Icons.cloud_download,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildExampleCard(
                    context,
                    title: 'HTTP Basics',
                    subtitle: 'GET, POST, PUT, DELETE methods & status codes',
                    icon: Icons.http,
                    color: Colors.blue,
                    onTap: () => _navigateTo(
                      context,
                      const HttpBasicsExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'JSON Parsing',
                    subtitle: 'fromJson, toJson, nested JSON, collections',
                    icon: Icons.data_object,
                    color: Colors.green,
                    onTap: () => _navigateTo(
                      context,
                      const JsonParsingExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'FutureBuilder',
                    subtitle: 'Loading states, error handling, RefreshIndicator',
                    icon: Icons.hourglass_empty,
                    color: Colors.purple,
                    onTap: () => _navigateTo(
                      context,
                      const FutureBuilderExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'CRUD API',
                    subtitle: 'Full CRUD dengan API lokal (localhost:8000)',
                    icon: Icons.storage,
                    color: Colors.deepOrange,
                    onTap: () => _navigateTo(
                      context,
                      const CrudApiExamplePage(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Pertemuan 09 - Local Persistence
            _buildSectionHeader(
              context,
              'Pertemuan 09',
              'Local Persistence Flutter',
              Colors.green,
              Icons.storage,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildExampleCard(
                    context,
                    title: 'SharedPreferences',
                    subtitle: 'Key-value storage untuk settings sederhana',
                    icon: Icons.settings,
                    color: Colors.blue,
                    onTap: () => _navigateTo(
                      context,
                      const SharedPreferencesExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'SQLite (sqflite)',
                    subtitle: 'Database relasional lokal dengan CRUD',
                    icon: Icons.table_chart,
                    color: Colors.orange,
                    onTap: () => _navigateTo(
                      context,
                      const SqfliteExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Hive NoSQL',
                    subtitle: 'Fast key-value database, type adapters',
                    icon: Icons.hive,
                    color: Colors.amber,
                    onTap: () => _navigateTo(
                      context,
                      const HiveExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Secure Storage',
                    subtitle: 'Encrypted storage untuk token & password',
                    icon: Icons.shield,
                    color: Colors.indigo,
                    onTap: () => _navigateTo(
                      context,
                      const SecureStorageExamplePage(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Pertemuan 10 - Firebase Authentication
            _buildSectionHeader(
              context,
              'Pertemuan 10',
              'Firebase Authentication',
              Colors.deepOrange,
              Icons.lock,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildExampleCard(
                    context,
                    title: 'Firebase Auth',
                    subtitle: 'Email/Password & Google Sign-In',
                    icon: Icons.person,
                    color: Colors.deepOrange,
                    onTap: () => _navigateTo(
                      context,
                      const FirebaseAuthExamplePage(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Pertemuan 11 - Cloud Firestore
            _buildSectionHeader(
              context,
              'Pertemuan 11',
              'Cloud Database Firestore',
              Colors.blue,
              Icons.cloud,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildExampleCard(
                    context,
                    title: 'Cloud Firestore',
                    subtitle: 'CRUD, Realtime Listener, Security Rules',
                    icon: Icons.cloud_sync,
                    color: Colors.blue,
                    onTap: () => _navigateTo(
                      context,
                      const FirestoreExamplePage(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Pertemuan 12 - Hardware Access
            _buildSectionHeader(
              context,
              'Pertemuan 12',
              'Akses Hardware Device',
              Colors.purple,
              Icons.camera,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildExampleCard(
                    context,
                    title: 'Camera & Image Picker',
                    subtitle: 'Ambil foto dari gallery atau kamera',
                    icon: Icons.camera_alt,
                    color: Colors.purple,
                    onTap: () => _navigateTo(
                      context,
                      const CameraExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'GPS & Location',
                    subtitle: 'Geolocation, reverse geocoding, distance',
                    icon: Icons.location_on,
                    color: Colors.teal,
                    onTap: () => _navigateTo(
                      context,
                      const LocationExamplePage(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExampleCard(
                    context,
                    title: 'Share & URL Launcher',
                    subtitle: 'Share content, buka URL/apps external',
                    icon: Icons.share,
                    color: Colors.deepOrange,
                    onTap: () => _navigateTo(
                      context,
                      const ShareExamplePage(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Pertemuan 13 - Testing & Debugging
            _buildSectionHeader(
              context,
              'Pertemuan 13',
              'Testing & Debugging Flutter',
              Colors.blueGrey,
              Icons.bug_report,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildExampleCard(
                    context,
                    title: 'Testing & Debugging',
                    subtitle: 'Unit Test, Widget Test, Mocking, Debug Tips',
                    icon: Icons.science,
                    color: Colors.blueGrey,
                    onTap: () => _navigateTo(
                      context,
                      const TestingExamplePage(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Footer
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.grey[100],
              child: Column(
                children: [
                  const Text(
                    'Pemrograman Mobile S7 - 2026/2027',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Arigo, S.Kom., M.TI.',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title,
    String subtitle,
    Color color,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withAlpha(26),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFileChip(BuildContext context, String filename) {
    final command = 'dart run lib/pertemuan_02/$filename';
    return InkWell(
      onTap: () {
        Clipboard.setData(ClipboardData(text: command));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Copied: $command'),
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      borderRadius: BorderRadius.circular(4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.purple[50],
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: Colors.purple[200]!),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.copy, size: 12, color: Colors.purple[400]),
            const SizedBox(width: 4),
            Text(
              filename,
              style: TextStyle(
                fontSize: 11,
                fontFamily: 'monospace',
                color: Colors.purple[700],
              ),
            ),
          ],
        ),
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
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withAlpha(26),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey[400],
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateTo(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }
}
