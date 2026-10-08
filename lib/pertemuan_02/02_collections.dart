// ============================================
// PERTEMUAN 02 - COLLECTIONS (LIST, SET, MAP)
// Pemrograman Mobile - UMT
// ============================================

void main() {
  print('=== COLLECTIONS DART ===\n');

  // ----------------------------------------
  // 1. LIST (Array) - Ordered, Dapat Duplicate
  // ----------------------------------------
  print('1. LIST (Array)');
  print('-' * 30);

  // Deklarasi List dengan tipe eksplisit
  List<String> buah = ['Apel', 'Jeruk', 'Mangga', 'Pisang'];
  print('Daftar buah: $buah');
  print('Jumlah buah: ${buah.length}');

  // Akses elemen (index mulai dari 0)
  print('Buah pertama: ${buah[0]}');
  print('Buah terakhir: ${buah.last}');

  // Menambah elemen
  buah.add('Anggur');
  print('Setelah add: $buah');

  buah.addAll(['Semangka', 'Melon']);
  print('Setelah addAll: $buah');

  // Menyisipkan di posisi tertentu
  buah.insert(1, 'Strawberry');
  print('Setelah insert di index 1: $buah');

  // Menghapus elemen
  buah.remove('Jeruk');
  print('Setelah remove Jeruk: $buah');

  buah.removeAt(0);
  print('Setelah removeAt(0): $buah');

  // Mengecek keberadaan elemen
  print('Apakah ada Mangga? ${buah.contains('Mangga')}');
  print('Index Mangga: ${buah.indexOf('Mangga')}');

  print('');

  // ----------------------------------------
  // 2. LIST - Iterasi dan Operasi
  // ----------------------------------------
  print('2. LIST - Iterasi dan Operasi');
  print('-' * 30);

  List<int> angka = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

  // forEach
  print('Menggunakan forEach:');
  angka.forEach((n) => print('  Angka: $n'));

  // map - transformasi setiap elemen
  List<int> angkaKuadrat = angka.map((n) => n * n).toList();
  print('Kuadrat: $angkaKuadrat');

  // where - filter elemen
  List<int> angkaGenap = angka.where((n) => n % 2 == 0).toList();
  print('Genap saja: $angkaGenap');

  // reduce - menggabungkan semua elemen
  int total = angka.reduce((a, b) => a + b);
  print('Total: $total');

  // any & every
  print('Ada angka > 5? ${angka.any((n) => n > 5)}');
  print('Semua > 0? ${angka.every((n) => n > 0)}');

  // sort
  List<int> acak = [5, 2, 8, 1, 9, 3];
  acak.sort();
  print('Setelah sort: $acak');

  // reversed
  print('Reversed: ${acak.reversed.toList()}');

  print('');

  // ----------------------------------------
  // 3. SET - Unordered, Unique (Tidak ada duplicate)
  // ----------------------------------------
  print('3. SET - Unique Collection');
  print('-' * 30);

  Set<String> hobby = {'Coding', 'Gaming', 'Reading'};
  print('Hobby: $hobby');

  // Menambah elemen (duplicate akan diabaikan)
  hobby.add('Coding'); // Tidak akan ditambahkan karena sudah ada
  hobby.add('Music');
  print('Setelah add: $hobby');

  // Set dari List (menghilangkan duplicate)
  List<int> listDuplicate = [1, 2, 2, 3, 3, 3, 4, 4, 4, 4];
  Set<int> setUnique = listDuplicate.toSet();
  print('List dengan duplicate: $listDuplicate');
  print('Set (unique): $setUnique');

  // Operasi Set
  Set<int> setA = {1, 2, 3, 4, 5};
  Set<int> setB = {4, 5, 6, 7, 8};

  print('Set A: $setA');
  print('Set B: $setB');
  print('Union (A ∪ B): ${setA.union(setB)}');
  print('Intersection (A ∩ B): ${setA.intersection(setB)}');
  print('Difference (A - B): ${setA.difference(setB)}');

  print('');

  // ----------------------------------------
  // 4. MAP - Key-Value Pairs
  // ----------------------------------------
  print('4. MAP - Key-Value Pairs');
  print('-' * 30);

  // Deklarasi Map
  Map<String, int> nilai = {
    'Matematika': 90,
    'Fisika': 85,
    'Kimia': 88,
    'Biologi': 92,
  };
  print('Nilai: $nilai');

  // Akses value
  print('Nilai Matematika: ${nilai['Matematika']}');

  // Menambah/Update entry
  nilai['Bahasa Inggris'] = 87;
  nilai['Matematika'] = 95; // Update
  print('Setelah update: $nilai');

  // Menghapus entry
  nilai.remove('Kimia');
  print('Setelah remove Kimia: $nilai');

  // Cek keberadaan key/value
  print('Ada key Fisika? ${nilai.containsKey('Fisika')}');
  print('Ada value 95? ${nilai.containsValue(95)}');

  // Mendapatkan semua keys dan values
  print('Semua mata pelajaran: ${nilai.keys.toList()}');
  print('Semua nilai: ${nilai.values.toList()}');

  // Iterasi Map
  print('Iterasi Map:');
  nilai.forEach((mapel, score) {
    print('  $mapel: $score');
  });

  print('');

  // ----------------------------------------
  // 5. MAP - Contoh Praktis
  // ----------------------------------------
  print('5. MAP - Contoh Praktis');
  print('-' * 30);

  // Map untuk data mahasiswa
  Map<String, dynamic> mahasiswa = {
    'nim': '2026001',
    'nama': 'Budi Santoso',
    'jurusan': 'Teknik Informatika',
    'ipk': 3.75,
    'aktif': true,
    'mataKuliah': ['Mobile', 'Web', 'AI'],
  };

  print('Data Mahasiswa:');
  print('  NIM: ${mahasiswa['nim']}');
  print('  Nama: ${mahasiswa['nama']}');
  print('  Jurusan: ${mahasiswa['jurusan']}');
  print('  IPK: ${mahasiswa['ipk']}');
  print('  Status: ${mahasiswa['aktif'] ? 'Aktif' : 'Tidak Aktif'}');
  print('  Mata Kuliah: ${mahasiswa['mataKuliah']}');

  // List of Maps
  List<Map<String, dynamic>> daftarMahasiswa = [
    {'nim': '2026001', 'nama': 'Budi', 'ipk': 3.75},
    {'nim': '2026002', 'nama': 'Ani', 'ipk': 3.90},
    {'nim': '2026003', 'nama': 'Citra', 'ipk': 3.60},
  ];

  print('\nDaftar Mahasiswa:');
  for (var mhs in daftarMahasiswa) {
    print('  ${mhs['nim']} - ${mhs['nama']} (IPK: ${mhs['ipk']})');
  }

  print('');

  // ----------------------------------------
  // 6. SPREAD OPERATOR (...)
  // ----------------------------------------
  print('6. SPREAD OPERATOR (...)');
  print('-' * 30);

  List<int> list1 = [1, 2, 3];
  List<int> list2 = [4, 5, 6];

  // Menggabungkan list dengan spread
  List<int> gabungan = [...list1, ...list2];
  print('List 1: $list1');
  print('List 2: $list2');
  print('Gabungan: $gabungan');

  // Spread dengan kondisi (null-aware spread)
  List<int>? listMungkinNull;
  List<int> hasil = [...list1, ...?listMungkinNull];
  print('Dengan null-aware spread: $hasil');

  print('\n=== SELESAI ===');
}
