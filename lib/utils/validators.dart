/// Kumpulan fungsi validasi input form untuk transaksi dan kategori.
class Validators {
  const Validators._();

  /// Validasi judul transaksi: tidak boleh kosong.
  static String? title(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Judul transaksi wajib diisi';
    }
    if (value.trim().length > 100) {
      return 'Judul maksimal 100 karakter';
    }
    return null;
  }

  /// Validasi nominal transaksi: wajib angka dan lebih besar dari 0.
  static String? amount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Nominal wajib diisi';
    }
    final sanitized = value.trim().replaceAll(',', '.');
    final parsed = double.tryParse(sanitized);
    if (parsed == null) {
      return 'Nominal harus berupa angka yang valid';
    }
    if (parsed <= 0) {
      return 'Nominal harus lebih besar dari 0';
    }
    return null;
  }

  /// Mengubah teks input nominal menjadi angka [double] jika valid.
  static double? parseAmount(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final sanitized = value.trim().replaceAll(',', '.');
    return double.tryParse(sanitized);
  }

  /// Validasi nama kategori baru: tidak boleh kosong.
  static String? categoryName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Nama kategori wajib diisi';
    }
    if (value.trim().length > 40) {
      return 'Nama kategori maksimal 40 karakter';
    }
    return null;
  }
}
