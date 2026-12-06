// ============================================
// GRIDVIEW EXAMPLE
// Pertemuan 04 - Complex Layouts Flutter
// ============================================

import 'package:flutter/material.dart';

/// Halaman utama contoh GridView
class GridViewExamplePage extends StatelessWidget {
  const GridViewExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GridView Examples'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionCard(
            context,
            title: 'GridView.count()',
            subtitle: 'Grid dengan jumlah kolom tetap',
            icon: Icons.grid_view,
            color: Colors.pink,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const GridViewCountExample()),
            ),
          ),
          const SizedBox(height: 12),
          _buildSectionCard(
            context,
            title: 'GridView.extent()',
            subtitle: 'Grid berdasarkan max extent item',
            icon: Icons.view_module,
            color: Colors.amber,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const GridViewExtentExample()),
            ),
          ),
          const SizedBox(height: 12),
          _buildSectionCard(
            context,
            title: 'GridView.builder()',
            subtitle: 'Lazy loading dengan SliverGridDelegate',
            icon: Icons.build_circle,
            color: Colors.teal,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const GridViewBuilderExample()),
            ),
          ),
          const SizedBox(height: 12),
          _buildSectionCard(
            context,
            title: 'Product Grid (Praktis)',
            subtitle: 'Contoh grid produk seperti e-commerce',
            icon: Icons.shopping_bag,
            color: Colors.indigo,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProductGridExample()),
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
// 1. GRIDVIEW.COUNT
// ============================================

class GridViewCountExample extends StatefulWidget {
  const GridViewCountExample({super.key});

  @override
  State<GridViewCountExample> createState() => _GridViewCountExampleState();
}

class _GridViewCountExampleState extends State<GridViewCountExample> {
  int _crossAxisCount = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GridView.count()'),
        actions: [
          // Control untuk mengubah jumlah kolom
          PopupMenuButton<int>(
            icon: const Icon(Icons.grid_on),
            onSelected: (value) => setState(() => _crossAxisCount = value),
            itemBuilder: (context) => [
              const PopupMenuItem(value: 2, child: Text('2 Kolom')),
              const PopupMenuItem(value: 3, child: Text('3 Kolom')),
              const PopupMenuItem(value: 4, child: Text('4 Kolom')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Info banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: Colors.pink[50],
            child: Text(
              'crossAxisCount: $_crossAxisCount (jumlah kolom tetap)',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),

          // GridView.count
          Expanded(
            child: GridView.count(
              // Jumlah kolom (wajib)
              crossAxisCount: _crossAxisCount,

              // Jarak antar item secara vertikal
              mainAxisSpacing: 10,

              // Jarak antar item secara horizontal
              crossAxisSpacing: 10,

              // Rasio lebar:tinggi setiap item
              childAspectRatio: 1.0,

              // Padding di sekitar grid
              padding: const EdgeInsets.all(16),

              // Children (semua item didefinisikan langsung)
              children: List.generate(12, (index) => _buildGridItem(index)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGridItem(int index) {
    final colors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
    ];
    final color = colors[index % colors.length];

    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.4),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Text(
          '${index + 1}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// ============================================
// 2. GRIDVIEW.EXTENT
// ============================================

class GridViewExtentExample extends StatefulWidget {
  const GridViewExtentExample({super.key});

  @override
  State<GridViewExtentExample> createState() => _GridViewExtentExampleState();
}

class _GridViewExtentExampleState extends State<GridViewExtentExample> {
  double _maxExtent = 150;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GridView.extent()')),
      body: Column(
        children: [
          // Slider untuk mengubah maxCrossAxisExtent
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.amber[50],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'maxCrossAxisExtent: ${_maxExtent.toInt()}px',
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                const Text(
                  'Jumlah kolom otomatis berdasarkan max extent setiap item',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Slider(
                  value: _maxExtent,
                  min: 80,
                  max: 200,
                  divisions: 12,
                  label: '${_maxExtent.toInt()}px',
                  onChanged: (value) => setState(() => _maxExtent = value),
                ),
              ],
            ),
          ),

          // GridView.extent
          Expanded(
            child: GridView.extent(
              // Max lebar setiap item
              // Flutter akan menghitung jumlah kolom otomatis
              maxCrossAxisExtent: _maxExtent,

              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              padding: const EdgeInsets.all(16),

              // Children
              children: List.generate(20, (index) => _buildExtentItem(index)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExtentItem(int index) {
    final icons = [
      Icons.home,
      Icons.star,
      Icons.favorite,
      Icons.settings,
      Icons.person,
      Icons.notifications,
      Icons.camera,
      Icons.music_note,
    ];

    return Card(
      elevation: 2,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icons[index % icons.length], size: 32, color: Colors.blue[700]),
          const SizedBox(height: 8),
          Text(
            'Item ${index + 1}',
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

// ============================================
// 3. GRIDVIEW.BUILDER
// ============================================

class GridViewBuilderExample extends StatelessWidget {
  const GridViewBuilderExample({super.key});

  @override
  Widget build(BuildContext context) {
    // Simulasi data dari API
    final photos = List.generate(
      50,
      (index) => {
        'id': index,
        'title': 'Photo ${index + 1}',
        'likes': (index + 1) * 10,
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('GridView.builder()'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                '${photos.length} photos',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Info banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: Colors.teal[50],
            child: const Row(
              children: [
                Icon(Icons.bolt, color: Colors.teal),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Lazy loading: hanya build item yang visible',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          // GridView.builder
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),

              // Jumlah item
              itemCount: photos.length,

              // Delegate untuk mengatur grid layout
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 kolom
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.0,
              ),

              // Bisa juga pakai SliverGridDelegateWithMaxCrossAxisExtent:
              // gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              //   maxCrossAxisExtent: 200,
              //   mainAxisSpacing: 12,
              //   crossAxisSpacing: 12,
              // ),

              // Builder untuk setiap item
              itemBuilder: (context, index) {
                final photo = photos[index];
                return _buildPhotoCard(photo, index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoCard(Map<String, dynamic> photo, int index) {
    final colors = [
      Colors.blue,
      Colors.purple,
      Colors.teal,
      Colors.orange,
      Colors.pink,
    ];

    return Card(
      elevation: 4,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background color (placeholder untuk image)
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colors[index % colors.length],
                  colors[index % colors.length].withValues(alpha: 0.6),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Icon(Icons.image, color: Colors.white38, size: 48),
          ),

          // Overlay gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.7),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Content
          Positioned(
            bottom: 8,
            left: 8,
            right: 8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  photo['title'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    const Icon(Icons.favorite, color: Colors.red, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      '${photo['likes']}',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================
// 4. PRODUCT GRID (CONTOH PRAKTIS)
// ============================================

class ProductGridExample extends StatelessWidget {
  const ProductGridExample({super.key});

  @override
  Widget build(BuildContext context) {
    // Data produk
    final products = [
      {
        'name': 'Wireless Earbuds',
        'price': 299000,
        'rating': 4.8,
        'sold': 2400,
      },
      {
        'name': 'Smart Watch Pro',
        'price': 1599000,
        'rating': 4.9,
        'sold': 1800,
      },
      {
        'name': 'Bluetooth Speaker',
        'price': 450000,
        'rating': 4.5,
        'sold': 3200,
      },
      {'name': 'USB-C Hub', 'price': 350000, 'rating': 4.7, 'sold': 950},
      {
        'name': 'Mechanical Keyboard',
        'price': 899000,
        'rating': 4.6,
        'sold': 1100,
      },
      {'name': 'Gaming Mouse', 'price': 550000, 'rating': 4.8, 'sold': 2100},
      {'name': 'Webcam HD', 'price': 650000, 'rating': 4.4, 'sold': 780},
      {
        'name': 'Power Bank 20000mAh',
        'price': 280000,
        'rating': 4.7,
        'sold': 4500,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Grid'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.shopping_cart), onPressed: () {}),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.68, // Lebih tinggi dari lebar
        ),
        itemBuilder: (context, index) {
          return _buildProductCard(products[index], index);
        },
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product, int index) {
    final colors = [
      Colors.blue[100],
      Colors.purple[100],
      Colors.teal[100],
      Colors.orange[100],
    ];

    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product image placeholder
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              color: colors[index % colors.length],
              child: Stack(
                children: [
                  const Center(
                    child: Icon(Icons.devices, size: 48, color: Colors.white),
                  ),
                  // Discount badge
                  if (index % 3 == 0)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          '20% OFF',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  // Wishlist button
                  Positioned(
                    top: 8,
                    right: 8,
                    child: CircleAvatar(
                      radius: 14,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.favorite_border,
                        size: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Product info
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product name
                  Text(
                    product['name'],
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),

                  // Price
                  Text(
                    'Rp ${_formatPrice(product['price'])}',
                    style: TextStyle(
                      color: Colors.orange[800],
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Rating & Sold
                  Row(
                    children: [
                      const Icon(Icons.star, size: 12, color: Colors.amber),
                      const SizedBox(width: 2),
                      Text(
                        '${product['rating']}',
                        style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${product['sold']} sold',
                        style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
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
