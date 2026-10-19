// ============================================
// PERTEMUAN 02 - NULL SAFETY
// Pemrograman Mobile - UMT
// ============================================

void main() {
  print('=== NULL SAFETY DART ===\n');

  // ----------------------------------------
  // 1. NON-NULLABLE VS NULLABLE
  // ----------------------------------------
  print('1. NON-NULLABLE VS NULLABLE');
  print('-' * 30);

  // Non-nullable - TIDAK boleh null
  String nama = 'Budi';
  int umur = 21;
  print('nama: $nama (non-nullable)');
  print('umur: $umur (non-nullable)');

  // Ini akan ERROR jika di-uncomment:
  // nama = null; // ERROR: A value of type 'Null' can't be assigned

  // Nullable - BOLEH null (ditandai dengan ?)
  String? alamat; // Defaultnya null
  int? nomorTelepon;
  print('alamat: $alamat (nullable, default null)');
  print('nomorTelepon: $nomorTelepon (nullable, default null)');

  // Assign nilai ke nullable
  alamat = 'Jakarta';
  nomorTelepon = 081234567890;
  print('alamat setelah assign: $alamat');
  print('nomorTelepon setelah assign: $nomorTelepon');

  // Bisa di-assign null lagi
  alamat = null;
  print('alamat setelah null: $alamat');

  print('');

  // ----------------------------------------
  // 2. NULL-AWARE ACCESS OPERATOR (?.)
  // ----------------------------------------
  print('2. NULL-AWARE ACCESS OPERATOR (?.)');
  print('-' * 30);

  String? teks;

  // TANPA null-aware (akan crash jika null):
  // print(teks.length); // ERROR: Property 'length' cannot be accessed on 'String?'

  // DENGAN null-aware (?.)
  print('Panjang teks: ${teks?.length}'); // null (aman!)

  teks = 'Hello World';
  print('Panjang teks: ${teks?.length}'); // 11

  // Chaining null-aware
  String? kalimat;
  print('Uppercase: ${kalimat?.toUpperCase()?.trim()}'); // null (aman!)

  kalimat = '  flutter  ';
  print('Uppercase: ${kalimat?.toUpperCase().trim()}'); // FLUTTER

  print('');

  // ----------------------------------------
  // 3. NULL ASSERTION OPERATOR (!)
  // ----------------------------------------
  print('3. NULL ASSERTION OPERATOR (!)');
  print('-' * 30);

  String? mungkinNull = 'Pasti ada nilai';

  // Gunakan ! jika YAKIN nilainya tidak null
  String pastiAdaNilai = mungkinNull!;
  print('Nilai: $pastiAdaNilai');
  print('Panjang: ${mungkinNull!.length}');

  // HATI-HATI! Akan crash jika ternyata null:
  // String? memangNull;
  // print(memangNull!.length); // CRASH! Null check operator used on a null value

  print('');

  // ----------------------------------------
  // 4. NULL COALESCING OPERATOR (??)
  // ----------------------------------------
  print('4. NULL COALESCING OPERATOR (??)');
  print('-' * 30);

  String? username = "Arigo";
  String? email = 'user@email.com';

  // ?? memberikan default value jika null
  String displayName = username ?? 'Guest';
  print('Display name: $displayName'); // Guest

  String contactEmail = email ?? 'no-email@example.com';
  print('Contact email: $contactEmail'); // user@email.com

  // Bisa di-chain
  String? nama1;
  String? nama2;
  String? nama3 = 'Default Name';
  String finalName = nama1 ?? nama2 ?? nama3 ?? 'Anonymous';
  print('Final name: $finalName'); // Default Name

  print('');

  // ----------------------------------------
  // 5. NULL-AWARE ASSIGNMENT (??=)
  // ----------------------------------------
  print('5. NULL-AWARE ASSIGNMENT (??=)');
  print('-' * 30);

  String? kota;
  print('Kota sebelum: $kota');

  // ??= assign nilai HANYA jika variabel null
  kota ??= 'Tangerang';
  print('Kota setelah ??= Tangerang: $kota'); // Tangerang

  kota ??= 'Jakarta'; // Tidak akan di-assign karena sudah ada nilai
  print('Kota setelah ??= Jakarta: $kota'); // Masih Tangerang

  print('');

  // ----------------------------------------
  // 6. LATE KEYWORD
  // ----------------------------------------
  print('6. LATE KEYWORD');
  print('-' * 30);

  // late - menunda inisialisasi non-nullable
  // Berguna untuk variable yang akan di-set nanti tapi pasti akan di-set

  // Contoh penggunaan late
  late String pesan;

  // ... beberapa operasi ...
  pesan = 'Hello from late variable!';

  print('Pesan: $pesan');

  // HATI-HATI: Jika diakses sebelum di-assign, akan error
  // late String pesanLain;
  // print(pesanLain); // ERROR: LateInitializationError

  print('');

  // ----------------------------------------
  // 7. CONTOH PRAKTIS
  // ----------------------------------------
  print('7. CONTOH PRAKTIS');
  print('-' * 30);

  // Simulasi data user dari API
  Map<String, dynamic>? userData = {
    'name': 'Budi',
    'email': 'budi@email.com',
    'phone': null, // phone tidak ada
  };

  // Safe access dengan null safety
  String userName = userData?['name'] ?? 'Unknown';
  String userEmail = userData?['email'] ?? 'no-email';
  String userPhone = userData?['phone'] ?? 'No phone';

  print('User Name: $userName');
  print('User Email: $userEmail');
  print('User Phone: $userPhone');

  // Contoh function dengan nullable parameter
  print('\nGreeting dengan nullable:');
  print(greet('Ani', 'Ibu'));
  print(greet('Budi', null));
  print(greet('Citra'));

  print('\n=== SELESAI ===');
}

// Function dengan nullable parameter
String greet(String name, [String? title]) {
  if (title != null) {
    return 'Halo $title $name!';
  }
  return 'Halo $name!';
}
