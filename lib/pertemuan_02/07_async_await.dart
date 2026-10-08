// ============================================
// PERTEMUAN 02 - ASYNC / AWAIT & FUTURE
// Pemrograman Mobile - UMT
// ============================================

void main() async {
  print('=== ASYNC / AWAIT & FUTURE ===\n');

  // ----------------------------------------
  // 1. SYNCHRONOUS VS ASYNCHRONOUS
  // ----------------------------------------
  print('1. SYNCHRONOUS VS ASYNCHRONOUS');
  print('-' * 30);

  print('Synchronous: Kode dieksekusi berurutan');
  print('Asynchronous: Kode tidak memblokir eksekusi lainnya');
  print('');

  // ----------------------------------------
  // 2. FUTURE - BASIC
  // ----------------------------------------
  print('2. FUTURE - BASIC');
  print('-' * 30);

  print('Memulai Future...');

  // Future dengan then()
  Future<String> futureBasic = Future.delayed(
    Duration(seconds: 1),
    () => 'Data dari Future!',
  );

  futureBasic.then((value) {
    print('Hasil (then): $value');
  });

  print('Kode ini jalan duluan (non-blocking)');

  // Tunggu sebentar agar output terlihat
  await Future.delayed(Duration(seconds: 2));

  print('');

  // ----------------------------------------
  // 3. ASYNC / AWAIT
  // ----------------------------------------
  print('3. ASYNC / AWAIT');
  print('-' * 30);

  print('Mengambil data user...');
  String userData = await fetchUserData();
  print('Data user: $userData');

  print('');

  // ----------------------------------------
  // 4. MULTIPLE FUTURES
  // ----------------------------------------
  print('4. MULTIPLE FUTURES');
  print('-' * 30);

  print('Mengambil data secara berurutan...');

  // Sequential (satu per satu)
  var start = DateTime.now();

  String name = await fetchName();
  print('  Nama: $name');

  String email = await fetchEmail();
  print('  Email: $email');

  var end = DateTime.now();
  print('  Waktu sequential: ${end.difference(start).inMilliseconds}ms');

  print('');

  // ----------------------------------------
  // 5. FUTURE.WAIT (PARALLEL)
  // ----------------------------------------
  print('5. FUTURE.WAIT (PARALLEL)');
  print('-' * 30);

  print('Mengambil data secara parallel...');
  start = DateTime.now();

  // Parallel dengan Future.wait
  var results = await Future.wait([
    fetchName(),
    fetchEmail(),
    fetchPhone(),
  ]);

  print('  Nama: ${results[0]}');
  print('  Email: ${results[1]}');
  print('  Phone: ${results[2]}');

  end = DateTime.now();
  print('  Waktu parallel: ${end.difference(start).inMilliseconds}ms');

  print('');

  // ----------------------------------------
  // 6. ERROR HANDLING
  // ----------------------------------------
  print('6. ERROR HANDLING');
  print('-' * 30);

  // Dengan try-catch
  try {
    print('Mencoba fetch data yang error...');
    await fetchDataWithError();
  } catch (e) {
    print('Error caught: $e');
  }

  // Dengan .catchError
  fetchDataWithError().then((value) {
    print('Success: $value');
  }).catchError((error) {
    print('Error dengan catchError: $error');
  });

  await Future.delayed(Duration(milliseconds: 500));
  print('');

  // ----------------------------------------
  // 7. TIMEOUT
  // ----------------------------------------
  print('7. TIMEOUT');
  print('-' * 30);

  try {
    print('Fetch dengan timeout 1 detik...');
    var result = await slowFetch().timeout(
      Duration(seconds: 1),
      onTimeout: () => 'Timeout! Data default.',
    );
    print('Hasil: $result');
  } catch (e) {
    print('Error: $e');
  }

  print('');

  // ----------------------------------------
  // 8. PRACTICAL EXAMPLE
  // ----------------------------------------
  print('8. PRACTICAL EXAMPLE');
  print('-' * 30);

  print('Simulasi login...');
  try {
    var user = await login('admin', 'password123');
    print('Login berhasil!');
    print('  User: ${user['username']}');
    print('  Token: ${user['token']}');

    print('\nMengambil profil user...');
    var profile = await fetchProfile(user['token']!);
    print('Profil: $profile');
  } catch (e) {
    print('Login gagal: $e');
  }

  print('\n=== SELESAI ===');
}

// ============================================
// FUNCTION DEFINITIONS
// ============================================

/// Simulasi fetch data dengan delay
Future<String> fetchUserData() async {
  // Simulasi network delay
  await Future.delayed(Duration(milliseconds: 500));
  return 'User: Budi Santoso';
}

/// Fetch name dengan delay
Future<String> fetchName() async {
  await Future.delayed(Duration(milliseconds: 300));
  return 'Budi Santoso';
}

/// Fetch email dengan delay
Future<String> fetchEmail() async {
  await Future.delayed(Duration(milliseconds: 300));
  return 'budi@email.com';
}

/// Fetch phone dengan delay
Future<String> fetchPhone() async {
  await Future.delayed(Duration(milliseconds: 300));
  return '08123456789';
}

/// Simulasi error
Future<String> fetchDataWithError() async {
  await Future.delayed(Duration(milliseconds: 200));
  throw Exception('Network error! Server tidak merespon.');
}

/// Simulasi slow fetch
Future<String> slowFetch() async {
  await Future.delayed(Duration(seconds: 3));
  return 'Data setelah 3 detik';
}

/// Simulasi login
Future<Map<String, String>> login(String username, String password) async {
  await Future.delayed(Duration(milliseconds: 500));

  if (username == 'admin' && password == 'password123') {
    return {
      'username': username,
      'token': 'abc123xyz789',
    };
  }

  throw Exception('Username atau password salah');
}

/// Simulasi fetch profile
Future<Map<String, dynamic>> fetchProfile(String token) async {
  await Future.delayed(Duration(milliseconds: 300));

  if (token.isEmpty) {
    throw Exception('Token tidak valid');
  }

  return {
    'nama': 'Budi Santoso',
    'email': 'budi@email.com',
    'role': 'Admin',
  };
}
