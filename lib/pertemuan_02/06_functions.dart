// ============================================
// PERTEMUAN 02 - FUNCTIONS
// Pemrograman Mobile - UMT
// ============================================

void main() {
  print('=== FUNCTIONS DART ===\n');

  // ----------------------------------------
  // 1. BASIC FUNCTION
  // ----------------------------------------
  print('1. BASIC FUNCTION');
  print('-' * 30);

  // Memanggil function
  sapa();

  String pesan = sapaNama('Budi');
  print(pesan);

  int hasil = tambah(10, 5);
  print('10 + 5 = $hasil');

  print('');

  // ----------------------------------------
  // 2. ARROW FUNCTION
  // ----------------------------------------
  print('2. ARROW FUNCTION (=>)');
  print('-' * 30);

  print('5 x 3 = ${kali(5, 3)}');
  print('10 / 2 = ${bagi(10, 2)}');
  print('5 pangkat 2 = ${pangkat(5, 2)}');

  print('');

  // ----------------------------------------
  // 3. OPTIONAL PARAMETERS
  // ----------------------------------------
  print('3. OPTIONAL PARAMETERS');
  print('-' * 30);

  // Positional optional [param]
  print(sapaDenganGelar('Budi'));
  print(sapaDenganGelar('Budi', 'Dr.'));

  // Named optional {param}
  print(buatProfil(nama: 'Ani'));
  print(buatProfil(nama: 'Citra', umur: 25, kota: 'Jakarta'));

  print('');

  // ----------------------------------------
  // 4. DEFAULT VALUES
  // ----------------------------------------
  print('4. DEFAULT VALUES');
  print('-' * 30);

  print(hitungDiskon(100000)); // Diskon default 10%
  print(hitungDiskon(100000, diskon: 0.25)); // Diskon 25%

  print('');

  // ----------------------------------------
  // 5. ANONYMOUS FUNCTION (LAMBDA)
  // ----------------------------------------
  print('5. ANONYMOUS FUNCTION');
  print('-' * 30);

  List<int> angka = [1, 2, 3, 4, 5];

  // Anonymous function dengan forEach
  print('Angka dikali 2:');
  angka.forEach((n) {
    print('  $n x 2 = ${n * 2}');
  });

  // Anonymous function dengan map
  var kuadrat = angka.map((n) => n * n).toList();
  print('Kuadrat: $kuadrat');

  // Anonymous function dengan where (filter)
  var genap = angka.where((n) => n % 2 == 0).toList();
  print('Genap: $genap');

  print('');

  // ----------------------------------------
  // 6. FUNCTION AS VARIABLE
  // ----------------------------------------
  print('6. FUNCTION AS VARIABLE');
  print('-' * 30);

  // Menyimpan function di variable
  var operasi = tambah;
  print('Operasi tambah: ${operasi(5, 3)}');

  operasi = (a, b) => a - b; // Ganti dengan function lain
  print('Operasi kurang: ${operasi(5, 3)}');

  // Function type
  int Function(int, int) calculator = kali;
  print('Calculator kali: ${calculator(4, 5)}');

  print('');

  // ----------------------------------------
  // 7. HIGHER-ORDER FUNCTION
  // ----------------------------------------
  print('7. HIGHER-ORDER FUNCTION');
  print('-' * 30);

  // Function yang menerima function sebagai parameter
  var hasil1 = hitungDenganOperasi(10, 5, (a, b) => a + b);
  var hasil2 = hitungDenganOperasi(10, 5, (a, b) => a * b);

  print('10 + 5 (via higher-order) = $hasil1');
  print('10 * 5 (via higher-order) = $hasil2');

  // Filter list dengan custom function
  List<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

  var filtered1 = filterList(numbers, (n) => n > 5);
  var filtered2 = filterList(numbers, (n) => n % 2 == 0);

  print('Angka > 5: $filtered1');
  print('Angka genap: $filtered2');

  print('');

  // ----------------------------------------
  // 8. CLOSURE
  // ----------------------------------------
  print('8. CLOSURE');
  print('-' * 30);

  // Function yang mengembalikan function
  var counter = buatCounter();
  print('Counter: ${counter()}'); // 1
  print('Counter: ${counter()}'); // 2
  print('Counter: ${counter()}'); // 3

  var counterMulai10 = buatCounterDari(10);
  print('Counter dari 10: ${counterMulai10()}'); // 11
  print('Counter dari 10: ${counterMulai10()}'); // 12

  print('');

  // ----------------------------------------
  // 9. RECURSIVE FUNCTION
  // ----------------------------------------
  print('9. RECURSIVE FUNCTION');
  print('-' * 30);

  print('Factorial 5: ${factorial(5)}');
  print('Fibonacci 10: ${fibonacci(10)}');

  print('\n=== SELESAI ===');
}

// ============================================
// FUNCTION DEFINITIONS
// ============================================

// 1. Basic functions
void sapa() {
  print('Halo, selamat datang!');
}

String sapaNama(String nama) {
  return 'Halo, $nama!';
}

int tambah(int a, int b) {
  return a + b;
}

// 2. Arrow functions (single expression)
int kali(int a, int b) => a * b;
double bagi(double a, double b) => a / b;
int pangkat(int base, int exp) => exp == 0 ? 1 : base * pangkat(base, exp - 1);

// 3. Optional parameters
String sapaDenganGelar(String nama, [String? gelar]) {
  if (gelar != null) {
    return 'Halo, $gelar $nama!';
  }
  return 'Halo, $nama!';
}

String buatProfil({
  required String nama,
  int? umur,
  String? kota,
}) {
  var profil = 'Nama: $nama';
  if (umur != null) profil += ', Umur: $umur';
  if (kota != null) profil += ', Kota: $kota';
  return profil;
}

// 4. Default values
String hitungDiskon(double harga, {double diskon = 0.1}) {
  double potongan = harga * diskon;
  double hargaAkhir = harga - potongan;
  return 'Harga: $harga, Diskon: ${(diskon * 100).toInt()}%, Bayar: $hargaAkhir';
}

// 7. Higher-order function
int hitungDenganOperasi(int a, int b, int Function(int, int) operasi) {
  return operasi(a, b);
}

List<int> filterList(List<int> list, bool Function(int) test) {
  return list.where(test).toList();
}

// 8. Closure
int Function() buatCounter() {
  int count = 0;
  return () {
    count++;
    return count;
  };
}

int Function() buatCounterDari(int mulai) {
  int count = mulai;
  return () {
    count++;
    return count;
  };
}

// 9. Recursive functions
int factorial(int n) {
  if (n <= 1) return 1;
  return n * factorial(n - 1);
}

int fibonacci(int n) {
  if (n <= 1) return n;
  return fibonacci(n - 1) + fibonacci(n - 2);
}
