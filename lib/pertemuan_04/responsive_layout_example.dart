// ============================================
// RESPONSIVE LAYOUT EXAMPLE
// Pertemuan 04 - Complex Layouts Flutter
// MediaQuery, LayoutBuilder, Responsive Design
// ============================================

import 'package:flutter/material.dart';

/// Halaman utama contoh Responsive Layout
class ResponsiveLayoutExamplePage extends StatelessWidget {
  const ResponsiveLayoutExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Responsive Layout'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionCard(
            context,
            title: 'MediaQuery Info',
            subtitle: 'Lihat informasi device dari MediaQuery',
            icon: Icons.info,
            color: Colors.teal,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const MediaQueryInfoPage()),
            ),
          ),
          const SizedBox(height: 12),
          _buildSectionCard(
            context,
            title: 'Responsive Breakpoints',
            subtitle: 'Layout berbeda untuk mobile, tablet, desktop',
            icon: Icons.devices,
            color: Colors.purple,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ResponsiveBreakpointsPage(),
              ),
            ),
          ),
          const SizedBox(height: 12),
          _buildSectionCard(
            context,
            title: 'LayoutBuilder',
            subtitle: 'Widget yang rebuild berdasarkan constraint',
            icon: Icons.view_quilt,
            color: Colors.orange,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LayoutBuilderPage()),
            ),
          ),
          const SizedBox(height: 12),
          _buildSectionCard(
            context,
            title: 'Orientation Builder',
            subtitle: 'Layout berbeda untuk portrait & landscape',
            icon: Icons.screen_rotation,
            color: Colors.blue,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const OrientationBuilderPage()),
            ),
          ),
          const SizedBox(height: 12),
          _buildSectionCard(
            context,
            title: 'Responsive Grid',
            subtitle: 'Grid yang adaptif berdasarkan ukuran layar',
            icon: Icons.grid_view,
            color: Colors.green,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ResponsiveGridPage()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(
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
// 1. MEDIAQUERY INFO
// ============================================

class MediaQueryInfoPage extends StatelessWidget {
  const MediaQueryInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mendapatkan data dari MediaQuery
    final mediaQuery = MediaQuery.of(context);
    final size = mediaQuery.size;
    final padding = mediaQuery.padding;
    final viewInsets = mediaQuery.viewInsets;

    return Scaffold(
      appBar: AppBar(title: const Text('MediaQuery Info')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Info banner
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.teal[50],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.teal[200]!),
            ),
            child: const Row(
              children: [
                Icon(Icons.info, color: Colors.teal),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'MediaQuery memberikan informasi tentang ukuran layar, '
                    'orientasi, dan pengaturan aksesibilitas device.',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Size
          _buildInfoCard('Size', Icons.crop_square, Colors.blue, [
            _buildInfoRow('Width', '${size.width.toStringAsFixed(1)} px'),
            _buildInfoRow('Height', '${size.height.toStringAsFixed(1)} px'),
          ]),

          const SizedBox(height: 12),

          // Device Pixel Ratio
          _buildInfoCard('Device Info', Icons.phone_android, Colors.purple, [
            _buildInfoRow(
              'Pixel Ratio',
              mediaQuery.devicePixelRatio.toStringAsFixed(2),
            ),
            _buildInfoRow(
              'Text Scale',
              mediaQuery.textScaler.scale(1.0).toStringAsFixed(2),
            ),
            _buildInfoRow(
              'Platform Brightness',
              mediaQuery.platformBrightness.name,
            ),
          ]),

          const SizedBox(height: 12),

          // Orientation
          _buildInfoCard('Orientation', Icons.screen_rotation, Colors.orange, [
            _buildInfoRow('Current', mediaQuery.orientation.name),
            _buildInfoRow(
              'Is Portrait',
              (mediaQuery.orientation == Orientation.portrait).toString(),
            ),
          ]),

          const SizedBox(height: 12),

          // Padding (Safe Area)
          _buildInfoCard('Padding (Safe Area)', Icons.padding, Colors.green, [
            _buildInfoRow('Top', '${padding.top.toStringAsFixed(1)} px'),
            _buildInfoRow('Bottom', '${padding.bottom.toStringAsFixed(1)} px'),
            _buildInfoRow('Left', '${padding.left.toStringAsFixed(1)} px'),
            _buildInfoRow('Right', '${padding.right.toStringAsFixed(1)} px'),
          ]),

          const SizedBox(height: 12),

          // ViewInsets (Keyboard, etc)
          _buildInfoCard('View Insets', Icons.keyboard, Colors.red, [
            _buildInfoRow(
              'Bottom (Keyboard)',
              '${viewInsets.bottom.toStringAsFixed(1)} px',
            ),
            _buildInfoRow('Top', '${viewInsets.top.toStringAsFixed(1)} px'),
          ]),

          const SizedBox(height: 16),

          // Code example
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cara Penggunaan:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'final size = MediaQuery.of(context).size;\n'
                  'final width = size.width;\n'
                  'final height = size.height;\n\n'
                  '// Flutter 3.10+ (lebih efisien)\n'
                  'final size = MediaQuery.sizeOf(context);',
                  style: TextStyle(fontFamily: 'monospace', fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(
    String title,
    IconData icon,
    Color color,
    List<Widget> children,
  ) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const Divider(),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600])),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

// ============================================
// 2. RESPONSIVE BREAKPOINTS
// ============================================

class ResponsiveBreakpointsPage extends StatelessWidget {
  const ResponsiveBreakpointsPage({super.key});

  // Breakpoints umum
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    // Tentukan device type berdasarkan width
    String deviceType;
    Color deviceColor;
    IconData deviceIcon;

    if (width < mobileBreakpoint) {
      deviceType = 'Mobile';
      deviceColor = Colors.blue;
      deviceIcon = Icons.phone_android;
    } else if (width < tabletBreakpoint) {
      deviceType = 'Tablet';
      deviceColor = Colors.purple;
      deviceIcon = Icons.tablet;
    } else {
      deviceType = 'Desktop';
      deviceColor = Colors.green;
      deviceIcon = Icons.desktop_windows;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Responsive Breakpoints')),
      body: Column(
        children: [
          // Header dengan info device
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: deviceColor,
            child: Column(
              children: [
                Icon(deviceIcon, color: Colors.white, size: 48),
                const SizedBox(height: 8),
                Text(
                  deviceType,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Width: ${width.toStringAsFixed(0)}px',
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          // Breakpoints info
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _buildBreakpointChip(
                  'Mobile',
                  '< 600px',
                  Colors.blue,
                  width < mobileBreakpoint,
                ),
                const SizedBox(width: 8),
                _buildBreakpointChip(
                  'Tablet',
                  '600-900px',
                  Colors.purple,
                  width >= mobileBreakpoint && width < tabletBreakpoint,
                ),
                const SizedBox(width: 8),
                _buildBreakpointChip(
                  'Desktop',
                  '> 900px',
                  Colors.green,
                  width >= tabletBreakpoint,
                ),
              ],
            ),
          ),

          // Content yang berbeda berdasarkan breakpoint
          Expanded(child: _buildResponsiveContent(context, width)),
        ],
      ),
    );
  }

  Widget _buildBreakpointChip(
    String label,
    String range,
    Color color,
    bool isActive,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? color : Colors.grey[200],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                color: isActive ? Colors.white : Colors.grey[600],
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            Text(
              range,
              style: TextStyle(
                color: isActive ? Colors.white70 : Colors.grey[500],
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveContent(BuildContext context, double width) {
    // Layout berbeda untuk setiap breakpoint
    if (width < mobileBreakpoint) {
      // Mobile: Single column
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Mobile Layout (Single Column)',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...List.generate(4, (i) => _buildContentCard(i)),
        ],
      );
    } else if (width < tabletBreakpoint) {
      // Tablet: 2 columns
      return GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.5,
        children: List.generate(4, (i) => _buildContentCard(i)),
      );
    } else {
      // Desktop: Sidebar + content
      return Row(
        children: [
          // Sidebar
          Container(
            width: 250,
            color: Colors.grey[100],
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Sidebar Menu',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                ...['Dashboard', 'Products', 'Orders', 'Settings'].map(
                  (item) => ListTile(
                    leading: const Icon(Icons.circle, size: 8),
                    title: Text(item),
                    onTap: () {},
                  ),
                ),
              ],
            ),
          ),
          // Main content
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,
              padding: const EdgeInsets.all(16),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: List.generate(6, (i) => _buildContentCard(i)),
            ),
          ),
        ],
      );
    }
  }

  Widget _buildContentCard(int index) {
    final colors = [Colors.blue, Colors.orange, Colors.purple, Colors.teal];
    return Card(
      color: colors[index % colors.length][50],
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.widgets, color: colors[index % colors.length], size: 32),
            const SizedBox(height: 8),
            Text(
              'Card ${index + 1}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// 3. LAYOUTBUILDER
// ============================================

class LayoutBuilderPage extends StatelessWidget {
  const LayoutBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LayoutBuilder')),
      body: Column(
        children: [
          // Info banner
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.orange[50],
            child: const Row(
              children: [
                Icon(Icons.info, color: Colors.orange),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'LayoutBuilder memberikan constraints dari parent widget, '
                    'bukan ukuran screen seperti MediaQuery.',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Left panel - narrow
                  Expanded(
                    flex: 1,
                    child: _buildLayoutBuilderDemo('Panel Kiri (flex: 1)'),
                  ),
                  const SizedBox(width: 16),
                  // Right panel - wider
                  Expanded(
                    flex: 2,
                    child: _buildLayoutBuilderDemo('Panel Kanan (flex: 2)'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLayoutBuilderDemo(String title) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // constraints memberikan ukuran yang tersedia dari parent
          final maxWidth = constraints.maxWidth;
          final maxHeight = constraints.maxHeight;

          // Tentukan layout berdasarkan width yang tersedia
          final isNarrow = maxWidth < 200;

          return Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange[100],
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(8),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Width: ${maxWidth.toStringAsFixed(0)}px',
                      style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                    ),
                    Text(
                      'Height: ${maxHeight.toStringAsFixed(0)}px',
                      style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),

              // Content yang adaptif
              Expanded(
                child: Center(
                  child: isNarrow
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.view_agenda, size: 32),
                            const SizedBox(height: 8),
                            const Text(
                              'Narrow Layout',
                              style: TextStyle(fontSize: 12),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.view_sidebar, size: 32),
                            const SizedBox(width: 12),
                            const Text('Wide Layout'),
                          ],
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ============================================
// 4. ORIENTATION BUILDER
// ============================================

class OrientationBuilderPage extends StatelessWidget {
  const OrientationBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('OrientationBuilder')),
      body: OrientationBuilder(
        builder: (context, orientation) {
          final isPortrait = orientation == Orientation.portrait;

          return Column(
            children: [
              // Orientation indicator
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                color: isPortrait ? Colors.blue : Colors.green,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isPortrait
                          ? Icons.stay_current_portrait
                          : Icons.stay_current_landscape,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      isPortrait ? 'Portrait Mode' : 'Landscape Mode',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: GridView.count(
                  // 2 kolom di portrait, 4 kolom di landscape
                  crossAxisCount: isPortrait ? 2 : 4,
                  padding: const EdgeInsets.all(16),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  children: List.generate(
                    8,
                    (index) => Card(
                      color: Colors
                          .primaries[index % Colors.primaries.length][100],
                      child: Center(
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Instructions
              Container(
                padding: const EdgeInsets.all(12),
                color: Colors.grey[100],
                child: const Text(
                  'Rotasi device untuk melihat perubahan layout',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ============================================
// 5. RESPONSIVE GRID
// ============================================

class ResponsiveGridPage extends StatelessWidget {
  const ResponsiveGridPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Responsive Grid')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Hitung jumlah kolom berdasarkan lebar
          final width = constraints.maxWidth;
          int crossAxisCount;

          if (width < 400) {
            crossAxisCount = 2;
          } else if (width < 600) {
            crossAxisCount = 3;
          } else if (width < 900) {
            crossAxisCount = 4;
          } else {
            crossAxisCount = 6;
          }

          return Column(
            children: [
              // Info banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                color: Colors.green[50],
                child: Text(
                  'Width: ${width.toStringAsFixed(0)}px → $crossAxisCount columns',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),

              // Grid
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: 20,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    return Card(
                      color: Colors
                          .primaries[index % Colors.primaries.length][100],
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.widgets,
                              color: Colors
                                  .primaries[index % Colors.primaries.length],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${index + 1}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
