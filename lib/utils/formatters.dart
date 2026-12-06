import 'package:intl/intl.dart';

/// Utilitas pemformatan mata uang Rupiah dan tanggal lokal Indonesia (`id_ID`).
class Formatters {
  const Formatters._();

  static final NumberFormat _rupiahFormat = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  static final DateFormat _dateFormat = DateFormat('d MMM yyyy', 'id_ID');
  static final DateFormat _fullDateFormat =
      DateFormat('EEEE, d MMMM yyyy', 'id_ID');
  static final DateFormat _monthYearFormat = DateFormat('MMMM yyyy', 'id_ID');
  static final DateFormat _isoDateFormat = DateFormat('yyyy-MM-dd');
  static final DateFormat _monthKeyFormat = DateFormat('yyyy-MM');

  /// Memformat nominal angka menjadi string Rupiah, contoh: `Rp 25.000`.
  static String rupiah(num amount) => _rupiahFormat.format(amount);

  /// Memformat tanggal singkat, contoh: `6 Des 2026`.
  static String date(DateTime date) => _dateFormat.format(date);

  /// Memformat tanggal lengkap dengan nama hari, contoh: `Minggu, 6 Desember 2026`.
  static String fullDate(DateTime date) => _fullDateFormat.format(date);

  /// Memformat bulan dan tahun, contoh: `Desember 2026`.
  static String monthYear(DateTime date) => _monthYearFormat.format(date);

  /// Memformat tanggal ke format ISO (`yyyy-MM-dd`) untuk database/API.
  static String isoDate(DateTime date) => _isoDateFormat.format(date);

  /// Memformat kunci bulan (`yyyy-MM`) untuk filter dan penyimpanan preferensi.
  static String monthKey(DateTime date) => _monthKeyFormat.format(date);

  /// Mem-parsing string kunci bulan (`yyyy-MM`) menjadi [DateTime] awal bulan.
  static DateTime? parseMonthKey(String? key) {
    if (key == null || key.trim().isEmpty) return null;
    final parts = key.split('-');
    if (parts.length != 2) return null;
    final year = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    if (year == null || month == null || month < 1 || month > 12) return null;
    return DateTime(year, month);
  }
}
