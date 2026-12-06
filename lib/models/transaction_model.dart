import '../utils/formatters.dart';

/// Jenis transaksi keuangan.
enum TransactionType {
  income,
  expense;

  String get dbValue => name;

  String get label =>
      this == TransactionType.income ? 'Pemasukan' : 'Pengeluaran';

  static TransactionType fromString(String? value) {
    if (value == 'income') return TransactionType.income;
    return TransactionType.expense;
  }
}

/// Model transaksi yang merepresentasikan tabel `transactions` dan cache `transactions_cache`.
class TransactionModel {
  const TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    this.categoryId,
    required this.transactionDate,
    this.note,
    this.createdAt,
    this.updatedAt,
    this.categoryName,
    this.categoryIcon,
    this.categoryColor,
  });

  final String id;
  final String title;
  final double amount;
  final TransactionType type;
  final String? categoryId;
  final DateTime transactionDate;
  final String? note;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  // Data kategori hasil join Supabase atau denormalisasi dari cache sqflite.
  final String? categoryName;
  final String? categoryIcon;
  final String? categoryColor;

  /// Membuat [TransactionModel] dari response Supabase (`select=*,categories(*)`).
  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    final categoryData = json['categories'];
    String? catName = json['category_name']?.toString();
    String? catIcon = json['category_icon']?.toString();
    String? catColor = json['category_color']?.toString();

    if (categoryData is Map<String, dynamic>) {
      catName ??= categoryData['name']?.toString();
      catIcon ??= categoryData['icon']?.toString();
      catColor ??= categoryData['color']?.toString();
    }

    final rawAmount = json['amount'];
    final parsedAmount = rawAmount is num
        ? rawAmount.toDouble()
        : double.tryParse(rawAmount?.toString() ?? '0') ?? 0.0;

    return TransactionModel(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      amount: parsedAmount,
      type: TransactionType.fromString(json['type']?.toString()),
      categoryId: json['category_id']?.toString(),
      transactionDate: DateTime.tryParse(
            json['transaction_date']?.toString() ?? '',
          ) ??
          DateTime.now(),
      note: json['note']?.toString(),
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'].toString())
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'].toString())
          : null,
      categoryName: catName,
      categoryIcon: catIcon,
      categoryColor: catColor,
    );
  }

  /// Mengonversi ke Map untuk payload insert/update ke Supabase.
  Map<String, dynamic> toJson() {
    return {
      'title': title.trim(),
      'amount': amount,
      'type': type.dbValue,
      'category_id': categoryId,
      'transaction_date': Formatters.isoDate(transactionDate),
      'note': (note != null && note!.trim().isNotEmpty) ? note!.trim() : null,
    };
  }

  /// Mengonversi ke Map untuk disimpan pada tabel `transactions_cache` di sqflite.
  Map<String, dynamic> toCacheMap({required DateTime syncedAt}) {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'type': type.dbValue,
      'category_id': categoryId,
      'transaction_date': Formatters.isoDate(transactionDate),
      'note': note,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'category_name': categoryName,
      'category_icon': categoryIcon,
      'category_color': categoryColor,
      'synced_at': syncedAt.toIso8601String(),
    };
  }

  TransactionModel copyWith({
    String? id,
    String? title,
    double? amount,
    TransactionType? type,
    String? categoryId,
    bool clearCategory = false,
    DateTime? transactionDate,
    String? note,
    bool clearNote = false,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? categoryName,
    String? categoryIcon,
    String? categoryColor,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      categoryId: clearCategory ? null : (categoryId ?? this.categoryId),
      transactionDate: transactionDate ?? this.transactionDate,
      note: clearNote ? null : (note ?? this.note),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      categoryName: categoryName ?? this.categoryName,
      categoryIcon: categoryIcon ?? this.categoryIcon,
      categoryColor: categoryColor ?? this.categoryColor,
    );
  }
}
