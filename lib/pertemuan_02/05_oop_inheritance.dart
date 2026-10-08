// ============================================
// PERTEMUAN 02 - OOP: INHERITANCE & MIXINS
// Pemrograman Mobile - UMT
// ============================================

void main() {
  print('=== OOP: INHERITANCE & MIXINS ===\n');

  // ----------------------------------------
  // 1. INHERITANCE (EXTENDS)
  // ----------------------------------------
  print('1. INHERITANCE (EXTENDS)');
  print('-' * 30);

  var kucing = Kucing('Kitty', 2);
  var anjing = Anjing('Buddy', 3, 'Golden Retriever');

  print('Kucing:');
  kucing.info();
  kucing.bersuara();

  print('\nAnjing:');
  anjing.info();
  anjing.bersuara();
  anjing.jemputBola();

  print('');

  // ----------------------------------------
  // 2. ABSTRACT CLASS
  // ----------------------------------------
  print('2. ABSTRACT CLASS');
  print('-' * 30);

  // var bangun = Bangun(); // ERROR: Abstract class tidak bisa di-instantiate

  var lingkaran = Lingkaran(7);
  var segiEmpat = SegiEmpat(5, 10);

  print('Lingkaran (r=7):');
  print('  Luas: ${lingkaran.hitungLuas().toStringAsFixed(2)}');
  print('  Keliling: ${lingkaran.hitungKeliling().toStringAsFixed(2)}');

  print('Segi Empat (5x10):');
  print('  Luas: ${segiEmpat.hitungLuas()}');
  print('  Keliling: ${segiEmpat.hitungKeliling()}');

  print('');

  // ----------------------------------------
  // 3. INTERFACE (IMPLEMENTS)
  // ----------------------------------------
  print('3. INTERFACE (IMPLEMENTS)');
  print('-' * 30);

  var mobil = Mobil('Toyota', 'Avanza');
  var sepeda = Sepeda('Polygon', 'Monarch');

  print('Mobil:');
  mobil.info();
  mobil.jalankan();
  mobil.berhenti();

  print('\nSepeda:');
  sepeda.info();
  sepeda.jalankan();
  sepeda.berhenti();

  print('');

  // ----------------------------------------
  // 4. MIXINS (WITH)
  // ----------------------------------------
  print('4. MIXINS (WITH)');
  print('-' * 30);

  var bebek = Bebek('Donald');
  print('Bebek ${bebek.nama}:');
  bebek.bersuara();
  bebek.berenang();
  bebek.terbang();

  var penguin = Penguin('Pingu');
  print('\nPenguin ${penguin.nama}:');
  penguin.bersuara();
  penguin.berenang();
  // penguin.terbang(); // Tidak bisa, Penguin tidak punya mixin Terbang

  print('');

  // ----------------------------------------
  // 5. POLYMORPHISM
  // ----------------------------------------
  print('5. POLYMORPHISM');
  print('-' * 30);

  List<Hewan> hewanList = [
    Kucing('Meow', 1),
    Anjing('Bark', 2, 'Bulldog'),
    Bebek('Quack'),
  ];

  print('Semua hewan bersuara:');
  for (var hewan in hewanList) {
    print('  ${hewan.nama}: ');
    hewan.bersuara();
  }

  print('\n=== SELESAI ===');
}

// ============================================
// CLASS DEFINITIONS
// ============================================

/// Base class (Parent)
class Hewan {
  String nama;
  int umur;

  Hewan(this.nama, [this.umur = 0]);

  void bersuara() {
    print('...');
  }

  void info() {
    print('  Nama: $nama, Umur: $umur tahun');
  }
}

/// Child class - Kucing
class Kucing extends Hewan {
  Kucing(super.nama, super.umur);

  @override
  void bersuara() {
    print('  Meow! Meow!');
  }
}

/// Child class - Anjing
class Anjing extends Hewan {
  String ras;

  Anjing(super.nama, super.umur, this.ras);

  @override
  void info() {
    super.info(); // Panggil method parent
    print('  Ras: $ras');
  }

  @override
  void bersuara() {
    print('  Guk! Guk!');
  }

  void jemputBola() {
    print('  $nama sedang menjemput bola...');
  }
}

// ============================================
// ABSTRACT CLASS
// ============================================

/// Abstract class - tidak bisa di-instantiate
abstract class Bangun {
  // Abstract method - harus di-implement oleh child
  double hitungLuas();
  double hitungKeliling();

  // Concrete method - bisa langsung digunakan
  void deskripsi() {
    print('Ini adalah bangun datar');
  }
}

class Lingkaran extends Bangun {
  double radius;

  Lingkaran(this.radius);

  @override
  double hitungLuas() {
    return 3.14159 * radius * radius;
  }

  @override
  double hitungKeliling() {
    return 2 * 3.14159 * radius;
  }
}

class SegiEmpat extends Bangun {
  double panjang;
  double lebar;

  SegiEmpat(this.panjang, this.lebar);

  @override
  double hitungLuas() {
    return panjang * lebar;
  }

  @override
  double hitungKeliling() {
    return 2 * (panjang + lebar);
  }
}

// ============================================
// INTERFACE (menggunakan implements)
// ============================================

/// Interface untuk kendaraan
abstract class Kendaraan {
  void jalankan();
  void berhenti();
  void info();
}

class Mobil implements Kendaraan {
  String merk;
  String model;

  Mobil(this.merk, this.model);

  @override
  void jalankan() {
    print('  Mobil $merk $model mulai berjalan...');
  }

  @override
  void berhenti() {
    print('  Mobil $merk $model berhenti.');
  }

  @override
  void info() {
    print('  Mobil: $merk $model');
  }
}

class Sepeda implements Kendaraan {
  String merk;
  String tipe;

  Sepeda(this.merk, this.tipe);

  @override
  void jalankan() {
    print('  Sepeda $merk $tipe mulai dikayuh...');
  }

  @override
  void berhenti() {
    print('  Sepeda $merk $tipe berhenti.');
  }

  @override
  void info() {
    print('  Sepeda: $merk $tipe');
  }
}

// ============================================
// MIXINS
// ============================================

/// Mixin untuk kemampuan berenang
mixin Berenang {
  void berenang() {
    print('  Splash! Sedang berenang...');
  }
}

/// Mixin untuk kemampuan terbang
mixin Terbang {
  void terbang() {
    print('  Whoosh! Sedang terbang...');
  }
}

/// Bebek bisa berenang DAN terbang
class Bebek extends Hewan with Berenang, Terbang {
  Bebek(super.nama);

  @override
  void bersuara() {
    print('  Kwek! Kwek!');
  }
}

/// Penguin hanya bisa berenang
class Penguin extends Hewan with Berenang {
  Penguin(super.nama);

  @override
  void bersuara() {
    print('  Noot! Noot!');
  }
}
