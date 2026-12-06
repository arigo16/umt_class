// ============================================
// CALCULATOR UNIT TEST
// Pertemuan 13 - Testing & Debugging
// ============================================
//
// Contoh unit test untuk Calculator class.
// Jalankan: flutter test test/calculator_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:umt_class/pertemuan_13/models/calculator.dart';

void main() {
  late Calculator calculator;

  setUp(() {
    calculator = Calculator();
  });

  group('Calculator - Basic Operations', () {
    test('add() menambahkan dua angka', () {
      expect(calculator.add(2, 3), equals(5));
      expect(calculator.add(-1, 1), equals(0));
      expect(calculator.add(0.1, 0.2), closeTo(0.3, 0.001));
      expect(calculator.add(-5, -3), equals(-8));
    });

    test('subtract() mengurangkan dua angka', () {
      expect(calculator.subtract(5, 3), equals(2));
      expect(calculator.subtract(1, 5), equals(-4));
      expect(calculator.subtract(-2, -3), equals(1));
      expect(calculator.subtract(0, 0), equals(0));
    });

    test('multiply() mengalikan dua angka', () {
      expect(calculator.multiply(3, 4), equals(12));
      expect(calculator.multiply(-2, 3), equals(-6));
      expect(calculator.multiply(-2, -3), equals(6));
      expect(calculator.multiply(0, 100), equals(0));
    });

    test('divide() membagi dua angka', () {
      expect(calculator.divide(10, 2), equals(5));
      expect(calculator.divide(7, 2), equals(3.5));
      expect(calculator.divide(-6, 2), equals(-3));
      expect(calculator.divide(0, 5), equals(0));
    });

    test('divide() throws error jika dibagi nol', () {
      expect(
        () => calculator.divide(10, 0),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('modulo() menghitung sisa bagi', () {
      expect(calculator.modulo(10, 3), equals(1));
      expect(calculator.modulo(10, 5), equals(0));
      expect(calculator.modulo(7, 4), equals(3));
    });

    test('modulo() throws error jika modulo dengan nol', () {
      expect(
        () => calculator.modulo(10, 0),
        throwsA(isA<ArgumentError>()),
      );
    });
  });

  group('Calculator - Power', () {
    test('power() menghitung pangkat', () {
      expect(calculator.power(2, 3), equals(8));
      expect(calculator.power(5, 0), equals(1));
      expect(calculator.power(10, 1), equals(10));
      expect(calculator.power(3, 4), equals(81));
    });

    test('power() throws error untuk eksponen negatif', () {
      expect(
        () => calculator.power(2, -1),
        throwsA(isA<ArgumentError>()),
      );
    });
  });

  group('Calculator - Factorial', () {
    test('factorial() menghitung faktorial', () {
      expect(calculator.factorial(0), equals(1));
      expect(calculator.factorial(1), equals(1));
      expect(calculator.factorial(5), equals(120));
      expect(calculator.factorial(7), equals(5040));
    });

    test('factorial() throws error untuk bilangan negatif', () {
      expect(
        () => calculator.factorial(-1),
        throwsA(isA<ArgumentError>()),
      );
    });
  });

  group('Calculator - Prime', () {
    test('isPrime() mengecek bilangan prima', () {
      expect(calculator.isPrime(2), isTrue);
      expect(calculator.isPrime(3), isTrue);
      expect(calculator.isPrime(5), isTrue);
      expect(calculator.isPrime(7), isTrue);
      expect(calculator.isPrime(11), isTrue);
      expect(calculator.isPrime(13), isTrue);
    });

    test('isPrime() return false untuk bukan prima', () {
      expect(calculator.isPrime(1), isFalse);
      expect(calculator.isPrime(0), isFalse);
      expect(calculator.isPrime(-5), isFalse);
      expect(calculator.isPrime(4), isFalse);
      expect(calculator.isPrime(6), isFalse);
      expect(calculator.isPrime(9), isFalse);
    });
  });

  group('Calculator - Fibonacci', () {
    test('fibonacci() menghitung fibonacci ke-n', () {
      expect(calculator.fibonacci(0), equals(0));
      expect(calculator.fibonacci(1), equals(1));
      expect(calculator.fibonacci(2), equals(1));
      expect(calculator.fibonacci(5), equals(5));
      expect(calculator.fibonacci(10), equals(55));
    });

    test('fibonacci() throws error untuk index negatif', () {
      expect(
        () => calculator.fibonacci(-1),
        throwsA(isA<ArgumentError>()),
      );
    });
  });

  group('Calculator - GCD & LCM', () {
    test('gcd() menghitung FPB', () {
      expect(calculator.gcd(12, 18), equals(6));
      expect(calculator.gcd(48, 36), equals(12));
      expect(calculator.gcd(7, 5), equals(1));
      expect(calculator.gcd(-12, 18), equals(6)); // handles negative
    });

    test('lcm() menghitung KPK', () {
      expect(calculator.lcm(4, 6), equals(12));
      expect(calculator.lcm(3, 5), equals(15));
      expect(calculator.lcm(12, 18), equals(36));
      expect(calculator.lcm(0, 5), equals(0));
    });
  });
}
