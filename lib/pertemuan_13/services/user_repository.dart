// ============================================
// USER REPOSITORY (untuk Mock Testing)
// Pertemuan 13 - Testing & Debugging
// ============================================
//
// Contoh repository pattern dengan abstraksi
// untuk demonstrasi mocking di unit test.

/// Model User
class User {
  final String id;
  final String name;
  final String email;
  final bool isActive;

  const User({
    required this.id,
    required this.name,
    required this.email,
    this.isActive = true,
  });

  User copyWith({
    String? id,
    String? name,
    String? email,
    bool? isActive,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  String toString() => 'User(id: $id, name: $name, email: $email)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          email == other.email &&
          isActive == other.isActive;

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ email.hashCode;
}

/// Abstract class untuk repository (bisa di-mock)
abstract class UserRepository {
  Future<List<User>> getAll();
  Future<User?> getById(String id);
  Future<User> create(User user);
  Future<User> update(User user);
  Future<void> delete(String id);
  Future<List<User>> search(String query);
}

/// Custom exception untuk repository
class RepositoryException implements Exception {
  final String message;
  final String? code;

  RepositoryException(this.message, {this.code});

  @override
  String toString() => 'RepositoryException: $message';
}

/// Implementasi konkret (bisa digunakan di production)
class UserRepositoryImpl implements UserRepository {
  final Map<String, User> _users = {};

  @override
  Future<List<User>> getAll() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _users.values.toList();
  }

  @override
  Future<User?> getById(String id) async {
    await Future.delayed(const Duration(milliseconds: 50));
    return _users[id];
  }

  @override
  Future<User> create(User user) async {
    await Future.delayed(const Duration(milliseconds: 100));

    if (_users.containsKey(user.id)) {
      throw RepositoryException('User dengan ID ${user.id} sudah ada');
    }

    _users[user.id] = user;
    return user;
  }

  @override
  Future<User> update(User user) async {
    await Future.delayed(const Duration(milliseconds: 100));

    if (!_users.containsKey(user.id)) {
      throw RepositoryException('User dengan ID ${user.id} tidak ditemukan');
    }

    _users[user.id] = user;
    return user;
  }

  @override
  Future<void> delete(String id) async {
    await Future.delayed(const Duration(milliseconds: 50));

    if (!_users.containsKey(id)) {
      throw RepositoryException('User dengan ID $id tidak ditemukan');
    }

    _users.remove(id);
  }

  @override
  Future<List<User>> search(String query) async {
    await Future.delayed(const Duration(milliseconds: 100));

    final lowercaseQuery = query.toLowerCase();
    return _users.values
        .where((user) =>
            user.name.toLowerCase().contains(lowercaseQuery) ||
            user.email.toLowerCase().contains(lowercaseQuery))
        .toList();
  }
}

/// Service yang menggunakan repository (untuk demonstrasi DI)
class UserService {
  final UserRepository _repository;

  UserService(this._repository);

  Future<List<User>> getActiveUsers() async {
    final users = await _repository.getAll();
    return users.where((u) => u.isActive).toList();
  }

  Future<User> registerUser({
    required String name,
    required String email,
  }) async {
    if (name.isEmpty) {
      throw ArgumentError('Nama tidak boleh kosong');
    }

    if (!_isValidEmail(email)) {
      throw ArgumentError('Format email tidak valid');
    }

    final user = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      email: email,
    );

    return _repository.create(user);
  }

  Future<User> deactivateUser(String id) async {
    final user = await _repository.getById(id);

    if (user == null) {
      throw RepositoryException('User tidak ditemukan');
    }

    return _repository.update(user.copyWith(isActive: false));
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
}
