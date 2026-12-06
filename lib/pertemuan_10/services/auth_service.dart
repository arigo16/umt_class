// ============================================
// AUTH SERVICE
// Pertemuan 10 - Firebase Authentication
// ============================================
//
// Service class untuk Firebase Authentication.
// Menangani login, register, logout, dan session.

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Custom exception untuk Auth errors
class AuthException implements Exception {
  final String message;
  final String? code;

  AuthException(this.message, {this.code});

  @override
  String toString() => message;
}

/// Service class untuk Firebase Auth
class AuthService {
  AuthService(this._auth);

  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  /// Stream status login
  Stream<User?> authStateChanges() => _auth.authStateChanges();

  /// User saat ini (nullable)
  User? get currentUser => _auth.currentUser;

  /// Cek apakah sudah login
  bool get isLoggedIn => currentUser != null;

  /// Register dengan Email/Password
  Future<UserCredential> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      // Update display name
      await cred.user?.updateDisplayName(name);

      // Kirim email verifikasi
      await cred.user?.sendEmailVerification();

      return cred;
    } on FirebaseAuthException catch (e) {
      throw AuthException(_authMessage(e), code: e.code);
    }
  }

  /// Login dengan Email/Password
  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw AuthException(_authMessage(e), code: e.code);
    }
  }

  /// Login dengan Google
  Future<UserCredential?> signInWithGoogle() async {
    try {
      // Tampilkan dialog pilih akun Google
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        return null; // User membatalkan
      }

      // Ambil auth details
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // Buat credential Firebase
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      return await _auth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw AuthException(_authMessage(e), code: e.code);
    } catch (e) {
      throw AuthException('Gagal login dengan Google: $e');
    }
  }

  /// Logout
  Future<void> logout() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }

  /// Kirim email reset password
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw AuthException(_authMessage(e), code: e.code);
    }
  }

  /// Kirim ulang email verifikasi
  Future<void> sendEmailVerification() async {
    try {
      await currentUser?.sendEmailVerification();
    } on FirebaseAuthException catch (e) {
      throw AuthException(_authMessage(e), code: e.code);
    }
  }

  /// Update display name
  Future<void> updateDisplayName(String name) async {
    await currentUser?.updateDisplayName(name);
    await currentUser?.reload();
  }

  /// Update photo URL
  Future<void> updatePhotoURL(String url) async {
    await currentUser?.updatePhotoURL(url);
    await currentUser?.reload();
  }

  /// Reload user data
  Future<void> reloadUser() async {
    await currentUser?.reload();
  }

  /// Terjemahan error Firebase Auth
  String _authMessage(FirebaseAuthException e) {
    return switch (e.code) {
      'invalid-credential' => 'Email atau password salah',
      'invalid-email' => 'Format email tidak valid',
      'user-disabled' => 'Akun dinonaktifkan',
      'user-not-found' => 'Akun tidak ditemukan',
      'wrong-password' => 'Password salah',
      'email-already-in-use' => 'Email sudah terdaftar',
      'operation-not-allowed' => 'Operasi tidak diizinkan',
      'weak-password' => 'Password terlalu lemah (min. 6 karakter)',
      'too-many-requests' => 'Terlalu banyak percobaan, coba lagi nanti',
      'network-request-failed' => 'Periksa koneksi internet',
      'requires-recent-login' => 'Silakan login ulang',
      _ => 'Terjadi kesalahan (${e.code})',
    };
  }
}
