// ============================================
// CAMERA & IMAGE PICKER EXAMPLE
// Pertemuan 12 - Akses Hardware
// ============================================
//
// Contoh penggunaan image_picker dan camera package:
// - Ambil foto dari gallery
// - Ambil foto dari kamera
// - Preview dan simpan foto
//
// CATATAN: Untuk menjalankan contoh ini:
// - Android: Tambahkan permission di AndroidManifest.xml
// - iOS: Tambahkan NSCameraUsageDescription di Info.plist

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CameraExamplePage extends StatefulWidget {
  const CameraExamplePage({super.key});

  @override
  State<CameraExamplePage> createState() => _CameraExamplePageState();
}

class _CameraExamplePageState extends State<CameraExamplePage> {
  final ImagePicker _picker = ImagePicker();
  File? _image;
  List<File> _multipleImages = [];
  bool _isLoading = false;

  Future<void> _pickFromGallery() async {
    setState(() => _isLoading = true);

    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        setState(() => _image = File(pickedFile.path));
        _showSnackBar('Foto berhasil diambil dari gallery');
      }
    } catch (e) {
      _showSnackBar('Error: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _pickFromCamera() async {
    setState(() => _isLoading = true);

    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
        preferredCameraDevice: CameraDevice.rear,
      );

      if (pickedFile != null) {
        setState(() => _image = File(pickedFile.path));
        _showSnackBar('Foto berhasil diambil dari kamera');
      }
    } catch (e) {
      _showSnackBar('Error: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _pickMultipleImages() async {
    setState(() => _isLoading = true);

    try {
      final List<XFile> pickedFiles = await _picker.pickMultiImage(
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (pickedFiles.isNotEmpty) {
        setState(() {
          _multipleImages = pickedFiles.map((f) => File(f.path)).toList();
        });
        _showSnackBar('${pickedFiles.length} foto dipilih');
      }
    } catch (e) {
      _showSnackBar('Error: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _pickVideo() async {
    setState(() => _isLoading = true);

    try {
      final XFile? pickedFile = await _picker.pickVideo(
        source: ImageSource.gallery,
        maxDuration: const Duration(minutes: 5),
      );

      if (pickedFile != null) {
        _showSnackBar('Video dipilih: ${pickedFile.name}');
      }
    } catch (e) {
      _showSnackBar('Error: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _clearImage() {
    setState(() {
      _image = null;
      _multipleImages.clear();
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Camera & Image Picker'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        actions: [
          if (_image != null || _multipleImages.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear),
              onPressed: _clearImage,
              tooltip: 'Hapus foto',
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Info Card
                  Card(
                    color: Colors.purple[50],
                    child: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Icon(Icons.camera_alt, color: Colors.purple),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Package image_picker memudahkan akses '
                              'ke gallery dan kamera device.',
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Action Buttons
                  _buildActionButton(
                    icon: Icons.photo_library,
                    label: 'Pilih dari Gallery',
                    onTap: _pickFromGallery,
                    color: Colors.blue,
                  ),
                  const SizedBox(height: 12),
                  _buildActionButton(
                    icon: Icons.camera_alt,
                    label: 'Ambil Foto (Kamera)',
                    onTap: _pickFromCamera,
                    color: Colors.green,
                  ),
                  const SizedBox(height: 12),
                  _buildActionButton(
                    icon: Icons.photo_library_outlined,
                    label: 'Pilih Multiple Foto',
                    onTap: _pickMultipleImages,
                    color: Colors.orange,
                  ),
                  const SizedBox(height: 12),
                  _buildActionButton(
                    icon: Icons.videocam,
                    label: 'Pilih Video',
                    onTap: _pickVideo,
                    color: Colors.red,
                  ),

                  const SizedBox(height: 24),

                  // Single Image Preview
                  if (_image != null) ...[
                    const Text(
                      'Preview Foto:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        _image!,
                        fit: BoxFit.cover,
                        height: 300,
                        width: double.infinity,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Path: ${_image!.path}',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[600],
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],

                  // Multiple Images Preview
                  if (_multipleImages.isNotEmpty) ...[
                    const Text(
                      'Multiple Foto:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 120,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _multipleImages.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.file(
                                _multipleImages[index],
                                width: 120,
                                height: 120,
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],

                  const SizedBox(height: 24),

                  // Setup Guide
                  _buildSectionTitle('Setup Permission'),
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
                          'Android (AndroidManifest.xml):',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.all(8),
                          color: Colors.grey[900],
                          child: const SelectableText(
                            '<uses-permission android:name="android.permission.CAMERA"/>\n'
                            '<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>',
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 11,
                              color: Colors.lightGreenAccent,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'iOS (Info.plist):',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.all(8),
                          color: Colors.grey[900],
                          child: const SelectableText(
                            '<key>NSCameraUsageDescription</key>\n'
                            '<string>Aplikasi membutuhkan akses kamera</string>\n'
                            '<key>NSPhotoLibraryUsageDescription</key>\n'
                            '<string>Aplikasi membutuhkan akses gallery</string>',
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 11,
                              color: Colors.lightGreenAccent,
                            ),
                          ),
                        ),
                      ],
                    ),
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
                      '''final picker = ImagePicker();

// Dari gallery
final XFile? image = await picker.pickImage(
  source: ImageSource.gallery,
  maxWidth: 1920,
  maxHeight: 1080,
  imageQuality: 85,
);

// Dari kamera
final XFile? photo = await picker.pickImage(
  source: ImageSource.camera,
  preferredCameraDevice: CameraDevice.rear,
);

// Multiple images
final List<XFile> images = await picker.pickMultiImage();

// Video
final XFile? video = await picker.pickVideo(
  source: ImageSource.gallery,
  maxDuration: Duration(minutes: 5),
);

// Gunakan file
if (image != null) {
  final File file = File(image.path);
  // Upload atau tampilkan
}''',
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

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required Color color,
  }) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.purple,
        ),
      ),
    );
  }
}
