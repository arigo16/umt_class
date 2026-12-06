// ============================================
// API CONSTANTS
// Pertemuan 07 - REST API & JSON Parsing
// ============================================
//
// File ini menyimpan konstanta untuk API.
// BaseUrl dipisahkan agar mudah diganti saat development/production.
// API: project-api-v2 (Laravel Lumen)

/// Konstanta untuk API endpoints
class ApiConstants {
  // Private constructor untuk mencegah instantiation
  ApiConstants._();

  /// Base URL untuk API server
  /// Ganti sesuai dengan alamat server:
  /// - Localhost (emulator): http://10.0.2.2:8000
  /// - Localhost (device fisik): http://<IP_KOMPUTER>:8000
  /// - Production: https://api.example.com
  static const String baseUrl =
      'https://limited-analyses-berry-distributed.trycloudflare.com';

  // ============================================
  // HANDPHONE ENDPOINTS (Night Class)
  // ============================================
  static const String listHandphones = '/night/handphones';
  static const String addHandphone = '/night/handphones';
  static const String updateHandphone = '/night/handphones';
  static String deleteHandphone(int id) => '/night/handphones/$id';

  // ============================================
  // COLOR ENDPOINTS (Night Class)
  // ============================================
  static const String listColors = '/night/colors';
  static const String addColor = '/night/colors';
  static const String updateColor = '/night/colors';
  static String deleteColor(int id) => '/night/colors/$id';

  // ============================================
  // TYPE HANDPHONE ENDPOINTS (Night Class)
  // ============================================
  static const String listTypeHandphones = '/night/type-handphones';
  static const String addTypeHandphone = '/night/type-handphones';
  static const String updateTypeHandphone = '/night/type-handphones';
  static String deleteTypeHandphone(int id) => '/night/type-handphones/$id';

  // ============================================
  // CARS ENDPOINTS (Morning Class)
  // ============================================
  static const String listCars = '/cars';
  static const String addCar = '/cars';
  static String deleteCar(int id) => '/cars/$id';

  // ============================================
  // BRANDS ENDPOINTS (Morning Class)
  // ============================================
  static const String listBrands = '/brands';
  static const String addBrand = '/brands';
  static const String updateBrand = '/brands';

  // ============================================
  // HEADERS
  // ============================================
  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  static Map<String, String> authHeaders(String token) => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer $token',
  };
}
