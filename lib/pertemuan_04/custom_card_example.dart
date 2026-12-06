// ============================================
// CUSTOM CARD DESIGN EXAMPLE
// Pertemuan 04 - Complex Layouts Flutter
// ============================================

import 'package:flutter/material.dart';

/// Halaman contoh Custom Card Design
class CustomCardExamplePage extends StatelessWidget {
  const CustomCardExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Custom Card Design'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Section 1: Basic Card Properties
          _buildSectionTitle('1. Basic Card Properties'),
          const SizedBox(height: 8),
          _buildBasicCard(),

          const SizedBox(height: 24),

          // Section 2: Card dengan Shape Custom
          _buildSectionTitle('2. Card dengan RoundedRectangleBorder'),
          const SizedBox(height: 8),
          _buildShapedCard(),

          const SizedBox(height: 24),

          // Section 3: Product Card
          _buildSectionTitle('3. Product Card'),
          const SizedBox(height: 8),
          _buildProductCard(),

          const SizedBox(height: 24),

          // Section 4: Profile Card
          _buildSectionTitle('4. Profile Card'),
          const SizedBox(height: 8),
          _buildProfileCard(context),

          const SizedBox(height: 24),

          // Section 5: Info Card dengan Gradient
          _buildSectionTitle('5. Info Card dengan Gradient'),
          const SizedBox(height: 8),
          _buildGradientCard(),

          const SizedBox(height: 24),

          // Section 6: Interactive Card (InkWell)
          _buildSectionTitle('6. Interactive Card (InkWell)'),
          const SizedBox(height: 8),
          _buildInteractiveCard(context),

          const SizedBox(height: 24),

          // Section 7: Horizontal Card List
          _buildSectionTitle('7. Card dengan Action Buttons'),
          const SizedBox(height: 8),
          _buildCardWithActions(),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  // ============================================
  // 1. BASIC CARD
  // ============================================
  Widget _buildBasicCard() {
    return Card(
      // Tinggi shadow
      elevation: 10,

      // Warna background card
      color: Colors.white,

      // Warna shadow
      shadowColor: Colors.red,

      // Margin di luar card
      margin: EdgeInsets.zero,

      child: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Basic Card',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Card adalah widget Material Design yang digunakan untuk '
              'menampilkan informasi dalam kotak dengan elevation (shadow).',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================
  // 2. SHAPED CARD
  // ============================================
  Widget _buildShapedCard() {
    return Card(
      elevation: 6,

      // Shape untuk mengatur border radius
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        // Bisa juga tambahkan border
        side: BorderSide(color: Colors.blue.shade200, width: 1),
      ),

      // clipBehavior agar child mengikuti border radius
      clipBehavior: Clip.antiAlias,

      child: Column(
        children: [
          // Header dengan warna
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.blue,
            child: const Row(
              children: [
                Icon(Icons.info, color: Colors.white),
                SizedBox(width: 8),
                Text(
                  'Custom Shape Card',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          // Content
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Gunakan shape: RoundedRectangleBorder untuk mengatur '
              'border radius dan border style pada Card.',
            ),
          ),
        ],
      ),
    );
  }

  // ============================================
  // 3. PRODUCT CARD
  // ============================================
  Widget _buildProductCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          Container(
            height: 150,
            width: double.infinity,
            color: Colors.orange[100],
            child: Stack(
              children: [
                // Image placeholder
                const Center(
                  child: Icon(Icons.headphones, size: 64, color: Colors.orange),
                ),
                // Badge discount
                Positioned(
                  top: 12,
                  left: 12,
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
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                // Wishlist button
                Positioned(
                  top: 12,
                  right: 12,
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.favorite_border,
                      color: Colors.grey[600],
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Product Info
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category
                Text(
                  'Electronics',
                  style: TextStyle(
                    color: Colors.orange[600],
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),

                // Product name
                const Text(
                  'Wireless Earbuds Pro Max',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),

                // Rating
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '4.8',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '(2.4k reviews)',
                      style: TextStyle(color: Colors.grey[500], fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Price
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Rp 1.200.000',
                          style: TextStyle(
                            decoration: TextDecoration.lineThrough,
                            color: Colors.grey[500],
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          'Rp 960.000',
                          style: TextStyle(
                            color: Colors.orange[800],
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.add_shopping_cart, size: 18),
                      label: const Text('Add'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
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

  // ============================================
  // 4. PROFILE CARD
  // ============================================
  Widget _buildProfileCard(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Avatar
            const CircleAvatar(
              radius: 40,
              backgroundColor: Colors.blue,
              child: Text(
                'JD',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 16),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Diklik'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                    child: Text(
                      'John Doe',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Senior Software Engineer',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildProfileStat('Posts', '124'),
                      const SizedBox(width: 16),
                      _buildProfileStat('Followers', '5.2K'),
                      const SizedBox(width: 16),
                      _buildProfileStat('Following', '89'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(label, style: TextStyle(color: Colors.grey[500], fontSize: 12)),
      ],
    );
  }

  // ============================================
  // 5. GRADIENT CARD
  // ============================================
  Widget _buildGradientCard() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.purple, Colors.deepPurple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withValues(alpha: 0.4),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Premium Member',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Unlock All Features',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.purple,
                    ),
                    child: const Text('Upgrade Now'),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.workspace_premium,
              color: Colors.white24,
              size: 80,
            ),
          ],
        ),
      ),
    );
  }

  // ============================================
  // 6. INTERACTIVE CARD (INKWELL)
  // ============================================
  Widget _buildInteractiveCard(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        // Ripple effect saat di-tap
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Card tapped!'),
              duration: Duration(seconds: 1),
            ),
          );
        },
        onLongPress: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Card long pressed!'),
              duration: Duration(seconds: 1),
            ),
          );
        },
        // Border radius untuk ripple effect
        borderRadius: BorderRadius.circular(12),
        // Warna splash (ripple)
        splashColor: Colors.blue.withValues(alpha: 0.3),
        // Warna highlight saat ditekan
        highlightColor: Colors.blue.withValues(alpha: 0.1),
        child: const Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(Icons.touch_app, color: Colors.blue, size: 32),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tap or Long Press Me!',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      'InkWell memberikan ripple effect Material Design',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================
  // 7. CARD WITH ACTIONS
  // ============================================
  Widget _buildCardWithActions() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Image
          Container(
            height: 120,
            width: double.infinity,
            color: Colors.teal[100],
            child: const Center(
              child: Icon(Icons.landscape, size: 48, color: Colors.teal),
            ),
          ),

          // Content
          const Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Beautiful Landscape',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 4),
                Text(
                  'A stunning view of mountains and valleys captured during sunset.',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          // Divider
          const Divider(height: 1),

          // Actions
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share, size: 18),
                  label: const Text('Share'),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.favorite_border, size: 18),
                  label: const Text('Like'),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.bookmark_border, size: 18),
                  label: const Text('Save'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
