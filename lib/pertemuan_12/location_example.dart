// ============================================
// GPS & LOCATION EXAMPLE
// Pertemuan 12 - Akses Hardware
// ============================================
//
// Contoh penggunaan geolocator dan geocoding:
// - Dapatkan lokasi saat ini
// - Konversi koordinat ke alamat (reverse geocoding)
// - Hitung jarak antara 2 titik
// - Stream location updates
//
// CATATAN: Tambahkan permission di manifest/plist

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationExamplePage extends StatefulWidget {
  const LocationExamplePage({super.key});

  @override
  State<LocationExamplePage> createState() => _LocationExamplePageState();
}

class _LocationExamplePageState extends State<LocationExamplePage> {
  Position? _currentPosition;
  String? _currentAddress;
  bool _isLoading = false;
  String? _errorMessage;
  StreamSubscription<Position>? _positionStream;
  bool _isStreaming = false;

  // Contoh titik untuk hitung jarak (Monas Jakarta)
  final double _targetLat = -6.1754;
  final double _targetLng = 106.8272;

  @override
  void dispose() {
    _positionStream?.cancel();
    super.dispose();
  }

  Future<bool> _handlePermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() => _errorMessage = 'Location services tidak aktif');
      return false;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() => _errorMessage = 'Permission ditolak');
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() => _errorMessage = 'Permission ditolak permanen. '
          'Buka Settings untuk mengizinkan.');
      return false;
    }

    return true;
  }

  Future<void> _getCurrentLocation() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final hasPermission = await _handlePermission();
      if (!hasPermission) {
        setState(() => _isLoading = false);
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 15),
        ),
      );

      setState(() => _currentPosition = position);
      await _getAddressFromCoordinates(position);
    } catch (e) {
      setState(() => _errorMessage = 'Error: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _getAddressFromCoordinates(Position position) async {
    try {
      final placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        setState(() {
          _currentAddress = '${place.street}, ${place.subLocality}, '
              '${place.locality}, ${place.administrativeArea} '
              '${place.postalCode}, ${place.country}';
        });
      }
    } catch (e) {
      setState(() => _currentAddress = 'Tidak dapat mendapatkan alamat');
    }
  }

  void _toggleLocationStream() {
    if (_isStreaming) {
      _positionStream?.cancel();
      setState(() => _isStreaming = false);
    } else {
      _startLocationStream();
    }
  }

  Future<void> _startLocationStream() async {
    final hasPermission = await _handlePermission();
    if (!hasPermission) return;

    setState(() => _isStreaming = true);

    const locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10, // Update setiap 10 meter
    );

    _positionStream = Geolocator.getPositionStream(
      locationSettings: locationSettings,
    ).listen(
      (Position position) {
        setState(() => _currentPosition = position);
        _getAddressFromCoordinates(position);
      },
      onError: (error) {
        setState(() {
          _errorMessage = 'Stream error: $error';
          _isStreaming = false;
        });
      },
    );
  }

  double? _calculateDistance() {
    if (_currentPosition == null) return null;

    return Geolocator.distanceBetween(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
      _targetLat,
      _targetLng,
    );
  }

  Future<void> _openLocationSettings() async {
    await Geolocator.openLocationSettings();
  }

  Future<void> _openAppSettings() async {
    await Geolocator.openAppSettings();
  }

  @override
  Widget build(BuildContext context) {
    final distance = _calculateDistance();

    return Scaffold(
      appBar: AppBar(
        title: const Text('GPS & Location'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Info Card
            Card(
              color: Colors.teal[50],
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.teal),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Package geolocator untuk GPS, '
                        'geocoding untuk konversi koordinat ke alamat.',
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isLoading ? null : _getCurrentLocation,
                    icon: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.my_location),
                    label: const Text('Lokasi Sekarang'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _toggleLocationStream,
                    icon: Icon(_isStreaming ? Icons.stop : Icons.play_arrow),
                    label: Text(_isStreaming ? 'Stop Stream' : 'Start Stream'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          _isStreaming ? Colors.red : Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Error Message
            if (_errorMessage != null)
              Card(
                color: Colors.red[50],
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.error, color: Colors.red),
                          const SizedBox(width: 8),
                          Expanded(child: Text(_errorMessage!)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: _openLocationSettings,
                              child: const Text('Location Settings'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: _openAppSettings,
                              child: const Text('App Settings'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

            // Location Result
            if (_currentPosition != null) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.location_on, color: Colors.teal),
                          const SizedBox(width: 8),
                          const Text(
                            'Lokasi Anda',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          if (_isStreaming) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'LIVE',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildInfoRow(
                        'Latitude',
                        _currentPosition!.latitude.toStringAsFixed(6),
                      ),
                      _buildInfoRow(
                        'Longitude',
                        _currentPosition!.longitude.toStringAsFixed(6),
                      ),
                      _buildInfoRow(
                        'Altitude',
                        '${_currentPosition!.altitude.toStringAsFixed(1)} m',
                      ),
                      _buildInfoRow(
                        'Akurasi',
                        '${_currentPosition!.accuracy.toStringAsFixed(1)} m',
                      ),
                      _buildInfoRow(
                        'Kecepatan',
                        '${_currentPosition!.speed.toStringAsFixed(1)} m/s',
                      ),
                      if (_currentAddress != null) ...[
                        const Divider(),
                        const Text(
                          'Alamat:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _currentAddress!,
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              // Distance Calculation
              if (distance != null) ...[
                const SizedBox(height: 16),
                Card(
                  color: Colors.blue[50],
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.straighten, color: Colors.blue),
                            SizedBox(width: 8),
                            Text(
                              'Jarak ke Monas',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          distance > 1000
                              ? '${(distance / 1000).toStringAsFixed(2)} km'
                              : '${distance.toStringAsFixed(0)} m',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                        Text(
                          'Target: $_targetLat, $_targetLng',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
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
                      '<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>\n'
                      '<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>',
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
                      '<key>NSLocationWhenInUseUsageDescription</key>\n'
                      '<string>Aplikasi membutuhkan akses lokasi</string>\n'
                      '<key>NSLocationAlwaysUsageDescription</key>\n'
                      '<string>Aplikasi membutuhkan akses lokasi background</string>',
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
                '''// Cek & minta permission
bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
LocationPermission permission = await Geolocator.checkPermission();
if (permission == LocationPermission.denied) {
  permission = await Geolocator.requestPermission();
}

// Dapatkan lokasi sekali
Position position = await Geolocator.getCurrentPosition(
  locationSettings: LocationSettings(
    accuracy: LocationAccuracy.high,
  ),
);

// Stream lokasi (realtime)
Geolocator.getPositionStream(
  locationSettings: LocationSettings(
    accuracy: LocationAccuracy.high,
    distanceFilter: 10, // update tiap 10m
  ),
).listen((Position pos) {
  print('\${pos.latitude}, \${pos.longitude}');
});

// Reverse geocoding (koordinat -> alamat)
List<Placemark> placemarks = await placemarkFromCoordinates(
  position.latitude,
  position.longitude,
);

// Hitung jarak
double distance = Geolocator.distanceBetween(
  lat1, lng1, lat2, lng2,
); // dalam meter''',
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

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.teal,
        ),
      ),
    );
  }
}
