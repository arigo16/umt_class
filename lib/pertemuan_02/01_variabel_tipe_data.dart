// ============================================
// PERTEMUAN 02 - VARIABEL & TIPE DATA DART
// Pemrograman Mobile - UMT
// ============================================

// Contoh ini bisa dijalankan di DartPad: https://dartpad.dev
// Atau jalankan dengan: dart run lib/pertemuan_02/01_variabel_tipe_data.dart

void main() {
  print('=== VARIABEL & TIPE DATA DART ===\n');

  // ----------------------------------------
  // 1. TIPE DATA PRIMITIF
  // ----------------------------------------
  print('1. TIPE DATA PRIMITIF');
  print('-' * 30);

  // int - bilangan bulat
  int umur = 22;
  int tahunLahir = 2005;
  print('Umur: $umur tahun');
  print('Tahun Lahir: $tahunLahir');

  // double - bilangan desimal
  double tinggi = 175.5;
  double berat = 65.3;
  print('Tinggi: $tinggi cm');
  print('Berat: $berat kg');

  // String - teks
  String nama = 'Budi Santoso';
  String jurusan = "Teknik Informatika"; // bisa pakai '' atau ""
  print('Nama: $nama');
  print('Jurusan: $jurusan');

  // bool - boolean (true/false)
  bool aktif = true;
  bool lulus = false;
  print('Status Aktif: $aktif');
  print('Sudah Lulus: $lulus');

  print('');

  // ----------------------------------------
  // 2. TYPE INFERENCE DENGAN VAR
  // ----------------------------------------
  print('2. TYPE INFERENCE DENGAN VAR');
  print('-' * 30);

  // var - Dart otomatis menentukan tipe
  var kota = 'Tangerang'; // String
  var nilai = 85; // int
  var ipk = 3.75; // double
  var mahasiswaAktif = true; // bool

  print('Kota: $kota (${kota.runtimeType})');
  print('Nilai: $nilai (${nilai.runtimeType})');
  print('IPK: $ipk (${ipk.runtimeType})');
  print('Mahasiswa Aktif: $mahasiswaAktif (${mahasiswaAktif.runtimeType})');

  // CATATAN: Setelah var ditentukan tipenya, tidak bisa diubah
  // kota = 123; // ERROR! kota sudah bertipe String

  print('');

  // ----------------------------------------
  // 3. DYNAMIC - TIPE YANG BISA BERUBAH
  // ----------------------------------------
  print('3. DYNAMIC - TIPE YANG BISA BERUBAH');
  print('-' * 30);

  dynamic data = 'Hello';
  print('data = "$data" (${data.runtimeType})');

  data = 123;
  print('data = $data (${data.runtimeType})');

  data = 3.14;
  print('data = $data (${data.runtimeType})');

  data = true;
  print('data = $data (${data.runtimeType})');

  // CATATAN: Gunakan dynamic dengan hati-hati!
  // Lebih baik gunakan tipe eksplisit untuk type safety

  print('');

  // ----------------------------------------
  // 4. FINAL VS CONST
  // ----------------------------------------
  print('4. FINAL VS CONST');
  print('-' * 30);

  // final - nilai ditentukan saat runtime, tidak bisa diubah
  final waktuSekarang = DateTime.now();
  print('Waktu sekarang (final): $waktuSekarang');
  // waktuSekarang = DateTime.now(); // ERROR! final tidak bisa diubah

  // const - nilai ditentukan saat compile-time
  const pi = 3.14159;
  const namaUniversitas = 'Universitas Muhammadiyah Tangerang';
  print('PI (const): $pi');
  print('Universitas (const): $namaUniversitas');

  // const DateTime.now(); // ERROR! DateTime.now() tidak bisa const
  // karena nilainya berubah setiap dipanggil

  print('');

  // ----------------------------------------
  // 5. STRING INTERPOLATION
  // ----------------------------------------
  print('5. STRING INTERPOLATION');
  print('-' * 30);

  String namaMhs = 'Andi';
  int semester = 7;
  double ipkMhs = 3.85;

  // Cara 1: Menggunakan $variabel
  print('Nama: $namaMhs, Semester: $semester');

  // Cara 2: Menggunakan ${expression} untuk ekspresi
  print('IPK: ${ipkMhs.toStringAsFixed(1)}');
  print('Tahun depan semester ${semester + 1}');
  print('Nama uppercase: ${namaMhs.toUpperCase()}');

  // Cara 3: Concatenation (kurang disarankan)
  print('Mahasiswa ' + namaMhs + ' semester ' + semester.toString());

  print('');

  // ----------------------------------------
  // 6. OPERASI ARITMATIKA
  // ----------------------------------------
  print('6. OPERASI ARITMATIKA');
  print('-' * 30);

  int a = 10;
  int b = 3;

  print('a = $a, b = $b');
  print('a + b = ${a + b}'); // Penjumlahan
  print('a - b = ${a - b}'); // Pengurangan
  print('a * b = ${a * b}'); // Perkalian
  print('a / b = ${a / b}'); // Pembagian (hasil double)
  print('a ~/ b = ${a ~/ b}'); // Pembagian bulat
  print('a % b = ${a % b}'); // Modulo (sisa bagi)

  print('');

  // ----------------------------------------
  // 7. KONVERSI TIPE DATA
  // ----------------------------------------
  print('7. KONVERSI TIPE DATA');
  print('-' * 30);

  // String ke int
  String angkaString = '42';
  int angkaInt = int.parse(angkaString);
  print('String "$angkaString" -> int $angkaInt');

  // String ke double
  String desimalString = '3.14';
  double desimalDouble = double.parse(desimalString);
  print('String "$desimalString" -> double $desimalDouble');

  // int/double ke String
  int bilangan = 100;
  String bilanganString = bilangan.toString();
  print('int $bilangan -> String "$bilanganString"');

  // double ke int (membuang desimal)
  double desimal = 9.99;
  int bulat = desimal.toInt();
  print('double $desimal -> int $bulat');

  // int ke double
  int bilanganBulat = 5;
  double bilanganDesimal = bilanganBulat.toDouble();
  print('int $bilanganBulat -> double $bilanganDesimal');

  print('\n=== SELESAI ===');
}
