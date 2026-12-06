// ============================================
// LISTVIEW EXAMPLE
// Pertemuan 04 - Complex Layouts Flutter
// ============================================

import 'package:flutter/material.dart';

/// Halaman utama contoh ListView
class ListViewExamplePage extends StatelessWidget {
  const ListViewExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ListView Examples'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionCard(
            context,
            title: 'ListView Basic',
            subtitle: 'ListView dengan children langsung',
            icon: Icons.list,
            color: Colors.blue,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ListViewBasicExample()),
            ),
          ),
          const SizedBox(height: 12),
          _buildSectionCard(
            context,
            title: 'ListView.builder()',
            subtitle: 'Lazy loading - recommended untuk list panjang',
            icon: Icons.build,
            color: Colors.orange,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ListViewBuilderExample()),
            ),
          ),
          const SizedBox(height: 12),
          _buildSectionCard(
            context,
            title: 'ListView.separated()',
            subtitle: 'ListView dengan separator antar item',
            icon: Icons.view_list,
            color: Colors.green,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ListViewSeparatedExample(),
              ),
            ),
          ),
          const SizedBox(height: 12),
          _buildSectionCard(
            context,
            title: 'Horizontal ListView',
            subtitle: 'Scroll horizontal dengan SizedBox',
            icon: Icons.swap_horiz,
            color: Colors.purple,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ListViewHorizontalExample(),
              ),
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
          backgroundColor: color.withOpacity(0.2),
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
// 1. LISTVIEW BASIC
// ============================================

class ListViewBasicExample extends StatelessWidget {
  const ListViewBasicExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ListView Basic')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ListView basic dengan children yang didefinisikan langsung
          // Cocok untuk list dengan jumlah item sedikit dan tetap
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.deepOrange[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'ListView basic cocok untuk list dengan '
              'jumlah item sedikit dan tetap.',
              style: TextStyle(fontSize: 14),
            ),
          ),
          const SizedBox(height: 16),

          // Contoh item-item dalam ListView
          _buildInfoCard('Item 1', 'Deskripsi item pertama', Icons.looks_one),
          _buildInfoCard('Item 2', 'Deskripsi item kedua', Icons.looks_two),
          _buildInfoCard('Item 3', 'Deskripsi item ketiga', Icons.looks_3),
          _buildInfoCard('Item 4', 'Deskripsi item keempat', Icons.looks_4),
          _buildInfoCard('Item 5', 'Deskripsi item kelima', Icons.looks_5),

          const SizedBox(height: 16),

          // Bisa juga menampilkan widget lain
          const Card(
            color: Colors.amber,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Icon(Icons.info, size: 48, color: Colors.white),
                  SizedBox(height: 8),
                  Text(
                    'ListView bisa berisi berbagai jenis widget',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, String subtitle, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: Text(subtitle),
      ),
    );
  }
}

// ============================================
// 2. LISTVIEW.BUILDER
// ============================================

class ListViewBuilderExample extends StatelessWidget {
  const ListViewBuilderExample({super.key});

  @override
  Widget build(BuildContext context) {
    // Generate list data
    final items = List<Map<String, dynamic>>.generate(
      100,
      (index) => {
        'id': index,
        'title': 'Item ${index + 1}',
        'subtitle': 'Ini adalah deskripsi untuk item ${index + 1}',
        'icon': _getIcon(index),
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('ListView.builder()'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                '${items.length} items',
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
            color: Colors.orange[50],
            child: const Row(
              children: [
                Icon(Icons.bolt, color: Colors.orange),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'ListView.builder() hanya build item yang visible di layar (lazy loading)',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          // ListView.builder
          Expanded(
            child: ListView.builder(
              // Jumlah total item
              itemCount: items.length,

              // Function yang dipanggil untuk build setiap item
              // Hanya dipanggil saat item akan ditampilkan
              itemBuilder: (context, index) {
                final item = items[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: _getColor(index),
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(item['title']),
                    subtitle: Text(item['subtitle']),
                    trailing: Icon(item['icon'], color: _getColor(index)),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Tapped: ${item['title']}'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIcon(int index) {
    final icons = [
      Icons.star,
      Icons.favorite,
      Icons.thumb_up,
      Icons.bookmark,
      Icons.check_circle,
    ];
    return icons[index % icons.length];
  }

  Color _getColor(int index) {
    final colors = [
      Colors.blue,
      Colors.red,
      Colors.green,
      Colors.purple,
      Colors.orange,
    ];
    return colors[index % colors.length];
  }
}

// ============================================
// 3. LISTVIEW.SEPARATED
// ============================================

class ListViewSeparatedExample extends StatelessWidget {
  const ListViewSeparatedExample({super.key});

  @override
  Widget build(BuildContext context) {
    // Data contoh: list kontak
    final contacts = [
      {'name': 'Ahmad Fauzi', 'phone': '081234567890', 'initial': 'AF'},
      {'name': 'Budi Santoso', 'phone': '082345678901', 'initial': 'BS'},
      {'name': 'Citra Dewi', 'phone': '083456789012', 'initial': 'CD'},
      {'name': 'Dian Permata', 'phone': '084567890123', 'initial': 'DP'},
      {'name': 'Eko Prasetyo', 'phone': '085678901234', 'initial': 'EP'},
      {'name': 'Fitri Handayani', 'phone': '086789012345', 'initial': 'FH'},
      {'name': 'Gilang Ramadhan', 'phone': '087890123456', 'initial': 'GR'},
      {'name': 'Hana Safitri', 'phone': '088901234567', 'initial': 'HS'},
      {'name': 'Irfan Hakim', 'phone': '089012345678', 'initial': 'IH'},
      {'name': 'Jasmine Putri', 'phone': '081123456789', 'initial': 'JP'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('ListView.separated()')),
      body: Column(
        children: [
          // Info banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: Colors.green[50],
            child: const Row(
              children: [
                Icon(Icons.info, color: Colors.green),
                SizedBox(width: 8),
                Text(
                  'Menggunakan separatorBuilder untuk divider',
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),

          // ListView.separated
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),

              // Jumlah item
              itemCount: contacts.length,

              // Builder untuk setiap item
              itemBuilder: (context, index) {
                final contact = contacts[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor:
                        Colors.primaries[index % Colors.primaries.length],
                    child: Text(
                      contact['initial']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(
                    contact['name']!,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(contact['phone']!),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.phone, color: Colors.green),
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: const Icon(Icons.message, color: Colors.blue),
                        onPressed: () {},
                      ),
                    ],
                  ),
                );
              },

              // Builder untuk separator antar item
              separatorBuilder: (context, index) {
                return const Divider(
                  height: 1,
                  indent: 72, // Indent agar sejajar dengan text
                  endIndent: 16,
                  color: Colors.grey,
                  thickness: 1,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================
// 4. HORIZONTAL LISTVIEW
// ============================================

class ListViewHorizontalExample extends StatelessWidget {
  const ListViewHorizontalExample({super.key});

  @override
  Widget build(BuildContext context) {
    // Data kategori
    final categories = [
      {'name': 'Electronics', 'icon': Icons.devices, 'color': Colors.blue},
      {'name': 'Fashion', 'icon': Icons.checkroom, 'color': Colors.pink},
      {'name': 'Food', 'icon': Icons.restaurant, 'color': Colors.orange},
      {'name': 'Sports', 'icon': Icons.sports_soccer, 'color': Colors.green},
      {'name': 'Books', 'icon': Icons.book, 'color': Colors.purple},
      {'name': 'Music', 'icon': Icons.music_note, 'color': Colors.red},
      {'name': 'Games', 'icon': Icons.games, 'color': Colors.teal},
    ];

    // Data promo cards
    final promos = List.generate(
      5,
      (index) => {
        'title': 'Promo ${index + 1}',
        'discount': '${(index + 1) * 10}% OFF',
        'color': Colors.primaries[(index * 3) % Colors.primaries.length],
      },
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Horizontal ListView')),
      body: ListView(
        children: [
          // Info banner
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.purple[50],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.purple[200]!),
            ),
            child: const Row(
              children: [
                Icon(Icons.warning_amber, color: Colors.purple),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Horizontal ListView HARUS dibungkus dengan '
                    'widget yang punya height constraint (SizedBox, Container, dll)',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          // Section: Categories (Horizontal)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Categories',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),

          // Horizontal ListView untuk kategori
          // PENTING: Harus dibungkus dengan SizedBox yang punya height
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal, // Scroll horizontal
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return Container(
                  width: 80,
                  margin: const EdgeInsets.only(right: 12),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: (category['color'] as Color)
                            .withOpacity(0.2),
                        child: Icon(
                          category['icon'] as IconData,
                          color: category['color'] as Color,
                          size: 28,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        category['name'] as String,
                        style: const TextStyle(fontSize: 12),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 24),

          // Section: Promo Cards (Horizontal)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Promo Cards',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),

          // Horizontal ListView untuk promo cards
          SizedBox(
            height: 150,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: promos.length,
              itemBuilder: (context, index) {
                final promo = promos[index];
                return Container(
                  width: 250,
                  margin: const EdgeInsets.only(right: 16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        promo['color'] as Color,
                        (promo['color'] as Color).withOpacity(0.7),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          promo['title'] as String,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          promo['discount'] as String,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: promo['color'] as Color,
                          ),
                          child: const Text('Claim Now'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 24),

          // Section: Recent Items (Horizontal dengan Card)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Recent Items',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),

          SizedBox(
            height: 180,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 10,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.only(right: 12),
                  child: SizedBox(
                    width: 140,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Image placeholder
                        Container(
                          height: 100,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.image,
                              size: 40,
                              color: Colors.grey[500],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Product ${index + 1}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                'Rp ${(index + 1) * 50}.000',
                                style: TextStyle(
                                  color: Colors.green[700],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
