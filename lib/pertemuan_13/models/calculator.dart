// ============================================
// CALCULATOR CLASS (untuk Unit Test)
// Pertemuan 13 - Testing & Debugging
// ============================================
//
// Class sederhana untuk demonstrasi unit testing.
// Berisi operasi matematika dasar dan validasi.

class Calculator {
  /// Penjumlahan
  double add(double a, double b) => a + b;

  /// Pengurangan
  double subtract(double a, double b) => a - b;

  /// Perkalian
  double multiply(double a, double b) => a * b;

  /// Pembagian (dengan validasi)
  double divide(double a, double b) {
    if (b == 0) {
      throw ArgumentError('Tidak bisa membagi dengan nol');
    }
    return a / b;
  }

  /// Modulus / sisa bagi
  double modulo(double a, double b) {
    if (b == 0) {
      throw ArgumentError('Tidak bisa modulo dengan nol');
    }
    return a % b;
  }

  /// Pangkat
  double power(double base, int exponent) {
    if (exponent < 0) {
      throw ArgumentError('Eksponen harus >= 0');
    }

    double result = 1;
    for (int i = 0; i < exponent; i++) {
      result *= base;
    }
    return result;
  }

  /// Faktorial
  int factorial(int n) {
    if (n < 0) {
      throw ArgumentError('Faktorial tidak bisa untuk bilangan negatif');
    }
    if (n <= 1) return 1;

    int result = 1;
    for (int i = 2; i <= n; i++) {
      result *= i;
    }
    return result;
  }

  /// Cek bilangan prima
  bool isPrime(int n) {
    if (n < 2) return false;
    if (n == 2) return true;
    if (n % 2 == 0) return false;

    for (int i = 3; i * i <= n; i += 2) {
      if (n % i == 0) return false;
    }
    return true;
  }

  /// Fibonacci ke-n
  int fibonacci(int n) {
    if (n < 0) {
      throw ArgumentError('Index harus >= 0');
    }
    if (n <= 1) return n;

    int a = 0, b = 1;
    for (int i = 2; i <= n; i++) {
      int temp = a + b;
      a = b;
      b = temp;
    }
    return b;
  }

  /// Greatest Common Divisor (GCD)
  int gcd(int a, int b) {
    a = a.abs();
    b = b.abs();

    while (b != 0) {
      int temp = b;
      b = a % b;
      a = temp;
    }
    return a;
  }

  /// Least Common Multiple (LCM)
  int lcm(int a, int b) {
    if (a == 0 || b == 0) return 0;
    return (a.abs() * b.abs()) ~/ gcd(a, b);
  }
}
