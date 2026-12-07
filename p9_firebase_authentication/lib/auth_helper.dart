  class AuthValidator {
  static String? email(String? value) {
    final v = (value ?? '').trim();
    if (v.isEmpty) {
      return 'Email tidak boleh kosong';
    }
    final regex = RegExp(r'^[\w.+\-]+@[\w\-]+(\.[\w\-]+)+$');
    if (!regex.hasMatch(v)) {
      return 'Format email tidak valid (contoh: nama@email.com)';
    }
    return null; 
  }

  static String? password(String? value) {
    final v = (value ?? '').trim();
    if (v.isEmpty) {
      return 'Password tidak boleh kosong';
    }
    if (v.length < 6) {
      return 'Password minimal 6 karakter';
    }
    return null;
  }

  static String? konfirmasiPassword(String? value, String password) {
    final v = (value ?? '').trim();
    if (v.isEmpty) {
      return 'Konfirmasi password tidak boleh kosong';
    }
    if (v != password.trim()) {
      return 'Konfirmasi password tidak sama dengan password';
    }
    return null;
  }
}

String pesanErrorAuth(String code) {
  switch (code) {
    case 'invalid-email':
      return 'Format email tidak valid.';
    case 'user-disabled':
      return 'Akun ini telah dinonaktifkan.';
    case 'user-not-found':
      return 'Akun dengan email ini tidak ditemukan.';
    case 'wrong-password':
      return 'Password yang kamu masukkan salah.';
    case 'invalid-credential':
      return 'Email atau password salah.';
    case 'email-already-in-use':
      return 'Email sudah terdaftar. Silakan login atau gunakan email lain.';
    case 'weak-password':
      return 'Password terlalu lemah. Gunakan minimal 6 karakter.';
    case 'operation-not-allowed':
      return 'Login Email/Password belum diaktifkan di Firebase Console.';
    case 'network-request-failed':
      return 'Tidak ada koneksi internet. Periksa jaringan kamu.';
    case 'too-many-requests':
      return 'Terlalu banyak percobaan. Coba lagi beberapa saat lagi.';
    default:
      return 'Terjadi kesalahan. Silakan coba lagi.';
  }
}