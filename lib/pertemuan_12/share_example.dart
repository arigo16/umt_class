// ============================================
// SHARE & URL LAUNCHER EXAMPLE
// Pertemuan 12 - Akses Hardware
// ============================================
//
// Contoh penggunaan share_plus dan url_launcher:
// - Share teks ke aplikasi lain
// - Share file/gambar
// - Buka URL di browser
// - Buka WhatsApp, Email, Telepon

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class ShareExamplePage extends StatelessWidget {
  const ShareExamplePage({super.key});

  void _shareText(BuildContext context) {
    Share.share(
      'Halo! Ini contoh sharing dari Flutter.\n\n'
      'Pelajari lebih lanjut di: https://flutter.dev',
      subject: 'Belajar Flutter',
    );
  }

  void _shareWithSubject(BuildContext context) {
    Share.share(
      'Ini contoh share dengan subject.\n\n'
      'Subject akan muncul sebagai judul email jika di-share ke email.',
      subject: 'Contoh Subject Share',
    );
  }

  Future<void> _launchUrl(BuildContext context, String url) async {
    final uri = Uri.parse(url);

    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Tidak bisa membuka: $url')),
        );
      }
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> _launchInAppBrowser(BuildContext context, String url) async {
    final uri = Uri.parse(url);

    try {
      await launchUrl(uri, mode: LaunchMode.inAppBrowserView);
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> _makePhoneCall(BuildContext context, String phoneNumber) async {
    final uri = Uri(scheme: 'tel', path: phoneNumber);
    await _launchUrl(context, uri.toString());
  }

  Future<void> _sendSms(BuildContext context, String phoneNumber) async {
    final uri = Uri(scheme: 'sms', path: phoneNumber);
    await _launchUrl(context, uri.toString());
  }

  Future<void> _sendEmail(BuildContext context) async {
    final uri = Uri(
      scheme: 'mailto',
      path: 'example@email.com',
      queryParameters: {
        'subject': 'Halo dari Flutter',
        'body': 'Ini adalah contoh email dari aplikasi Flutter.',
      },
    );
    await _launchUrl(context, uri.toString());
  }

  Future<void> _openWhatsApp(BuildContext context, String phone) async {
    final uri = Uri.parse('https://wa.me/$phone?text=Halo dari Flutter!');
    await _launchUrl(context, uri.toString());
  }

  Future<void> _openMaps(BuildContext context) async {
    const lat = -6.1754;
    const lng = 106.8272;
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$lat,$lng',
    );
    await _launchUrl(context, uri.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Share & URL Launcher'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Info Card
            Card(
              color: Colors.deepOrange[50],
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.share, color: Colors.deepOrange),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'share_plus untuk sharing ke apps lain, '
                        'url_launcher untuk buka URL/apps external.',
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Share Section
            _buildSectionTitle('Share'),
            _buildActionCard(
              icon: Icons.share,
              title: 'Share Teks',
              subtitle: 'Bagikan teks ke aplikasi lain',
              color: Colors.blue,
              onTap: () => _shareText(context),
            ),
            _buildActionCard(
              icon: Icons.email,
              title: 'Share dengan Subject',
              subtitle: 'Share teks dengan subject (untuk email)',
              color: Colors.green,
              onTap: () => _shareWithSubject(context),
            ),

            const SizedBox(height: 24),

            // URL Launcher Section
            _buildSectionTitle('URL Launcher'),
            _buildActionCard(
              icon: Icons.language,
              title: 'Buka Website',
              subtitle: 'flutter.dev di browser external',
              color: Colors.indigo,
              onTap: () => _launchUrl(context, 'https://flutter.dev'),
            ),
            _buildActionCard(
              icon: Icons.web,
              title: 'In-App Browser',
              subtitle: 'Buka URL di dalam aplikasi',
              color: Colors.purple,
              onTap: () => _launchInAppBrowser(context, 'https://flutter.dev'),
            ),

            const SizedBox(height: 24),

            // Communication Section
            _buildSectionTitle('Komunikasi'),
            Row(
              children: [
                Expanded(
                  child: _buildSmallCard(
                    icon: Icons.phone,
                    label: 'Telepon',
                    color: Colors.green,
                    onTap: () => _makePhoneCall(context, '+6281234567890'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildSmallCard(
                    icon: Icons.sms,
                    label: 'SMS',
                    color: Colors.orange,
                    onTap: () => _sendSms(context, '+6281234567890'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildSmallCard(
                    icon: Icons.email,
                    label: 'Email',
                    color: Colors.red,
                    onTap: () => _sendEmail(context),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildSmallCard(
                    icon: Icons.chat,
                    label: 'WhatsApp',
                    color: Colors.teal,
                    onTap: () => _openWhatsApp(context, '6281234567890'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildActionCard(
              icon: Icons.map,
              title: 'Buka Maps',
              subtitle: 'Lokasi Monas di Google Maps',
              color: Colors.cyan,
              onTap: () => _openMaps(context),
            ),

            const SizedBox(height: 24),

            // Code Example
            _buildSectionTitle('Contoh Kode'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const SelectableText(
                '''// === SHARE ===
import 'package:share_plus/share_plus.dart';

// Share teks
Share.share('Hello World!', subject: 'Judul');

// Share dengan subject (untuk email)
Share.share('Konten pesan', subject: 'Subject Email');

// Share file
await Share.shareXFiles([XFile(path)], text: 'Caption');

// === URL LAUNCHER ===
import 'package:url_launcher/url_launcher.dart';

// Buka URL
final uri = Uri.parse('https://flutter.dev');
if (await canLaunchUrl(uri)) {
  await launchUrl(uri);
}

// In-app browser
await launchUrl(uri, mode: LaunchMode.inAppBrowserView);

// Telepon
await launchUrl(Uri(scheme: 'tel', path: '+62812345'));

// SMS
await launchUrl(Uri(scheme: 'sms', path: '+62812345'));

// Email
await launchUrl(Uri(
  scheme: 'mailto',
  path: 'email@example.com',
  queryParameters: {'subject': 'Hi', 'body': 'Hello'},
));

// WhatsApp
await launchUrl(Uri.parse('https://wa.me/62812345'));

// Maps
await launchUrl(Uri.parse(
  'https://www.google.com/maps/search/?api=1&query=-6.17,106.82'
));''',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11,
                  color: Colors.cyanAccent,
                ),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.deepOrange,
        ),
      ),
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  Widget _buildSmallCard({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, size: 32, color: color),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
