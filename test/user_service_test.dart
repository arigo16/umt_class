// ============================================
// USER SERVICE MOCK TEST
// Pertemuan 13 - Testing & Debugging
// ============================================
//
// Contoh mock testing dengan mocktail.
// Jalankan: flutter test test/user_service_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:umt_class/pertemuan_13/services/user_repository.dart';

// 1. Buat Mock class
class MockUserRepository extends Mock implements UserRepository {}

// 2. Register fallback untuk custom types
class FakeUser extends Fake implements User {}

void main() {
  late MockUserRepository mockRepository;
  late UserService userService;

  setUpAll(() {
    registerFallbackValue(FakeUser());
  });

  setUp(() {
    mockRepository = MockUserRepository();
    userService = UserService(mockRepository);
  });

  group('UserService.getActiveUsers', () {
    test('mengembalikan hanya user aktif', () async {
      // Arrange
      final users = [
        const User(id: '1', name: 'Alice', email: 'a@a.com', isActive: true),
        const User(id: '2', name: 'Bob', email: 'b@b.com', isActive: false),
        const User(id: '3', name: 'Charlie', email: 'c@c.com', isActive: true),
      ];
      when(() => mockRepository.getAll()).thenAnswer((_) async => users);

      // Act
      final result = await userService.getActiveUsers();

      // Assert
      expect(result.length, equals(2));
      expect(result.every((u) => u.isActive), isTrue);
      expect(result.map((u) => u.name), containsAll(['Alice', 'Charlie']));
      verify(() => mockRepository.getAll()).called(1);
    });

    test('mengembalikan list kosong jika tidak ada user aktif', () async {
      final users = [
        const User(id: '1', name: 'Bob', email: 'b@b.com', isActive: false),
      ];
      when(() => mockRepository.getAll()).thenAnswer((_) async => users);

      final result = await userService.getActiveUsers();

      expect(result, isEmpty);
    });

    test('mengembalikan list kosong jika tidak ada user', () async {
      when(() => mockRepository.getAll()).thenAnswer((_) async => []);

      final result = await userService.getActiveUsers();

      expect(result, isEmpty);
    });
  });

  group('UserService.registerUser', () {
    test('membuat user baru dengan data valid', () async {
      when(() => mockRepository.create(any())).thenAnswer(
        (invocation) async => invocation.positionalArguments[0] as User,
      );

      final result = await userService.registerUser(
        name: 'Test User',
        email: 'test@test.com',
      );

      expect(result.name, equals('Test User'));
      expect(result.email, equals('test@test.com'));
      expect(result.isActive, isTrue);
      verify(() => mockRepository.create(any())).called(1);
    });

    test('throws error jika nama kosong', () async {
      expect(
        () => userService.registerUser(name: '', email: 'test@test.com'),
        throwsA(isA<ArgumentError>()),
      );

      verifyNever(() => mockRepository.create(any()));
    });

    test('throws error jika email invalid - tanpa @', () async {
      expect(
        () => userService.registerUser(name: 'Test', email: 'invalid'),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('throws error jika email invalid - tanpa domain', () async {
      expect(
        () => userService.registerUser(name: 'Test', email: 'test@'),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('throws error jika email invalid - format salah', () async {
      expect(
        () => userService.registerUser(name: 'Test', email: '@test.com'),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('menerima email valid dengan subdomain', () async {
      when(() => mockRepository.create(any())).thenAnswer(
        (invocation) async => invocation.positionalArguments[0] as User,
      );

      final result = await userService.registerUser(
        name: 'Test',
        email: 'test@mail.example.com',
      );

      expect(result.email, equals('test@mail.example.com'));
    });
  });

  group('UserService.deactivateUser', () {
    test('menonaktifkan user yang ada', () async {
      const user = User(
        id: '1',
        name: 'Test',
        email: 't@t.com',
        isActive: true,
      );

      when(() => mockRepository.getById('1')).thenAnswer((_) async => user);
      when(() => mockRepository.update(any())).thenAnswer(
        (inv) async => inv.positionalArguments[0] as User,
      );

      final result = await userService.deactivateUser('1');

      expect(result.isActive, isFalse);
      expect(result.id, equals('1'));
      expect(result.name, equals('Test'));
      verify(() => mockRepository.getById('1')).called(1);
      verify(() => mockRepository.update(any())).called(1);
    });

    test('throws error jika user tidak ditemukan', () async {
      when(() => mockRepository.getById('999')).thenAnswer((_) async => null);

      expect(
        () => userService.deactivateUser('999'),
        throwsA(isA<RepositoryException>()),
      );

      verify(() => mockRepository.getById('999')).called(1);
      verifyNever(() => mockRepository.update(any()));
    });

    test('tidak mengubah data lain saat deactivate', () async {
      const user = User(
        id: '1',
        name: 'John Doe',
        email: 'john@example.com',
        isActive: true,
      );

      when(() => mockRepository.getById('1')).thenAnswer((_) async => user);
      when(() => mockRepository.update(any())).thenAnswer(
        (inv) async => inv.positionalArguments[0] as User,
      );

      final result = await userService.deactivateUser('1');

      expect(result.id, equals('1'));
      expect(result.name, equals('John Doe'));
      expect(result.email, equals('john@example.com'));
      expect(result.isActive, isFalse);
    });
  });

  group('UserRepository interaction verification', () {
    test('tidak memanggil repository saat validasi gagal', () async {
      try {
        await userService.registerUser(name: '', email: 'test@test.com');
      } catch (_) {}

      verifyNever(() => mockRepository.create(any()));
      verifyNever(() => mockRepository.getAll());
      verifyNever(() => mockRepository.getById(any()));
      verifyNever(() => mockRepository.update(any()));
      verifyNever(() => mockRepository.delete(any()));
    });

    test('repository.getAll dipanggil sekali untuk getActiveUsers', () async {
      when(() => mockRepository.getAll()).thenAnswer((_) async => []);

      await userService.getActiveUsers();
      await userService.getActiveUsers();

      verify(() => mockRepository.getAll()).called(2);
    });
  });
}

// Test untuk UserRepositoryImpl (integration-style)
void testUserRepositoryImpl() {
  group('UserRepositoryImpl', () {
    late UserRepositoryImpl repository;

    setUp(() {
      repository = UserRepositoryImpl();
    });

    test('create dan getById bekerja', () async {
      const user = User(id: '1', name: 'Test', email: 'test@test.com');

      await repository.create(user);
      final result = await repository.getById('1');

      expect(result, isNotNull);
      expect(result?.name, equals('Test'));
    });

    test('create throws jika ID sudah ada', () async {
      const user = User(id: '1', name: 'Test', email: 'test@test.com');

      await repository.create(user);

      expect(
        () => repository.create(user),
        throwsA(isA<RepositoryException>()),
      );
    });

    test('update bekerja untuk user yang ada', () async {
      const user = User(id: '1', name: 'Test', email: 'test@test.com');
      await repository.create(user);

      final updated = user.copyWith(name: 'Updated');
      final result = await repository.update(updated);

      expect(result.name, equals('Updated'));
    });

    test('delete menghapus user', () async {
      const user = User(id: '1', name: 'Test', email: 'test@test.com');
      await repository.create(user);

      await repository.delete('1');
      final result = await repository.getById('1');

      expect(result, isNull);
    });

    test('search menemukan user berdasarkan nama', () async {
      await repository.create(
        const User(id: '1', name: 'Alice', email: 'a@a.com'),
      );
      await repository.create(
        const User(id: '2', name: 'Bob', email: 'b@b.com'),
      );

      final result = await repository.search('alice');

      expect(result.length, equals(1));
      expect(result.first.name, equals('Alice'));
    });

    test('search menemukan user berdasarkan email', () async {
      await repository.create(
        const User(id: '1', name: 'Alice', email: 'alice@example.com'),
      );

      final result = await repository.search('example.com');

      expect(result.length, equals(1));
    });
  });
}
