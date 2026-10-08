// ============================================
// PERTEMUAN 02 - OOP: CLASS & OBJECT
// Pemrograman Mobile - UMT
// ============================================

void main() {
  print('=== OOP: CLASS & OBJECT ===\n');

  // ----------------------------------------
  // 1. MEMBUAT CLASS SEDERHANA
  // ----------------------------------------
  print('1. MEMBUAT CLASS SEDERHANA');
  print('-' * 30);

  // Membuat object dari class Mahasiswa
  var mhs1 = Mahasiswa('Budi Santoso', 21, 'Teknik Informatika');
  var mhs2 = Mahasiswa('Ani Wijaya', 20, 'Sistem Informasi');

  print('Mahasiswa 1:');
  print('  Nama: ${mhs1.nama}');
  print('  Umur: ${mhs1.umur}');
  print('  Jurusan: ${mhs1.jurusan}');

  print('Mahasiswa 2:');
  mhs2.perkenalan();

  print('');

  // ----------------------------------------
  // 2. NAMED PARAMETERS
  // ----------------------------------------
  print('2. NAMED PARAMETERS');
  print('-' * 30);

  var user1 = User(nama: 'Citra', email: 'citra@email.com');
  var user2 = User(nama: 'Doni', email: 'doni@email.com', umur: 25);

  print('User 1: ${user1.nama}, ${user1.email}, umur: ${user1.umur ?? "tidak diisi"}');
  print('User 2: ${user2.nama}, ${user2.email}, umur: ${user2.umur}');

  print('');

  // ----------------------------------------
  // 3. NAMED CONSTRUCTOR
  // ----------------------------------------
  print('3. NAMED CONSTRUCTOR');
  print('-' * 30);

  var point1 = Point(3, 4);
  var point2 = Point.origin();
  var point3 = Point.fromJson({'x': 5.0, 'y': 6.0});

  print('Point 1: (${point1.x}, ${point1.y})');
  print('Point 2 (origin): (${point2.x}, ${point2.y})');
  print('Point 3 (from JSON): (${point3.x}, ${point3.y})');

  print('');

  // ----------------------------------------
  // 4. GETTER & SETTER
  // ----------------------------------------
  print('4. GETTER & SETTER');
  print('-' * 30);

  var persegi = Persegi(10);
  print('Sisi: ${persegi.sisi}');
  print('Luas: ${persegi.luas}');
  print('Keliling: ${persegi.keliling}');

  persegi.sisi = 15;
  print('Setelah diubah - Sisi: ${persegi.sisi}');
  print('Setelah diubah - Luas: ${persegi.luas}');

  print('');

  // ----------------------------------------
  // 5. PRIVATE MEMBERS
  // ----------------------------------------
  print('5. PRIVATE MEMBERS');
  print('-' * 30);

  var rekening = Rekening('123456', 1000000);
  print('Nomor Rekening: ${rekening.nomorRekening}');
  print('Saldo: ${rekening.saldo}');

  rekening.setor(500000);
  print('Setelah setor 500000: ${rekening.saldo}');

  rekening.tarik(200000);
  print('Setelah tarik 200000: ${rekening.saldo}');

  print('');

  // ----------------------------------------
  // 6. FACTORY CONSTRUCTOR
  // ----------------------------------------
  print('6. FACTORY CONSTRUCTOR (Singleton)');
  print('-' * 30);

  var logger1 = Logger();
  var logger2 = Logger();

  print('logger1 == logger2: ${logger1 == logger2}'); // true (same instance)
  logger1.log('Ini adalah pesan log');

  print('\n=== SELESAI ===');
}

// ============================================
// CLASS DEFINITIONS
// ============================================

/// Class sederhana dengan constructor
class Mahasiswa {
  // Properties
  String nama;
  int umur;
  String jurusan;

  // Constructor (shorthand)
  Mahasiswa(this.nama, this.umur, this.jurusan);

  // Method
  void perkenalan() {
    print('  Halo, saya $nama');
    print('  Umur $umur tahun');
    print('  Jurusan $jurusan');
  }
}

/// Class dengan named parameters
class User {
  String nama;
  String email;
  int? umur; // nullable

  // Constructor dengan named parameters
  User({
    required this.nama,
    required this.email,
    this.umur, // optional
  });
}

/// Class dengan named constructor
class Point {
  double x;
  double y;

  // Default constructor
  Point(this.x, this.y);

  // Named constructor: origin
  Point.origin()
      : x = 0,
        y = 0;

  // Named constructor: from JSON
  Point.fromJson(Map<String, double> json)
      : x = json['x'] ?? 0,
        y = json['y'] ?? 0;

  // Method untuk menghitung jarak dari origin
  double distanceFromOrigin() {
    return (x * x + y * y);
  }
}

/// Class dengan getter & setter
class Persegi {
  double _sisi; // private (underscore prefix)

  Persegi(this._sisi);

  // Getter
  double get sisi => _sisi;
  double get luas => _sisi * _sisi;
  double get keliling => 4 * _sisi;

  // Setter dengan validasi
  set sisi(double nilai) {
    if (nilai > 0) {
      _sisi = nilai;
    } else {
      print('Error: Sisi harus positif!');
    }
  }
}

/// Class dengan private members
class Rekening {
  final String _nomorRekening;
  double _saldo;

  Rekening(this._nomorRekening, this._saldo);

  // Getter untuk mengakses private members
  String get nomorRekening => _nomorRekening;
  double get saldo => _saldo;

  // Methods
  void setor(double jumlah) {
    if (jumlah > 0) {
      _saldo += jumlah;
      print('Setor berhasil: $jumlah');
    }
  }

  void tarik(double jumlah) {
    if (jumlah > 0 && jumlah <= _saldo) {
      _saldo -= jumlah;
      print('Tarik berhasil: $jumlah');
    } else {
      print('Tarik gagal: saldo tidak cukup');
    }
  }
}

/// Singleton pattern dengan factory constructor
class Logger {
  // Static private instance
  static final Logger _instance = Logger._internal();

  // Factory constructor
  factory Logger() {
    return _instance;
  }

  // Private constructor
  Logger._internal();

  // Method
  void log(String message) {
    print('[LOG] $message');
  }
}
