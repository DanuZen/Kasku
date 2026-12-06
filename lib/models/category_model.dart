/// Model data kategori yang merepresentasikan tabel `categories` di Supabase.
class CategoryModel {
  const CategoryModel({
    required this.id,
    required this.name,
    this.icon = 'category',
    this.color = '#6C63FF',
    this.createdAt,
  });

  final String id;
  final String name;
  final String icon;
  final String color;
  final DateTime? createdAt;

  /// Membuat instance [CategoryModel] dari JSON Supabase atau Map lokal.
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      icon: (json['icon'] ?? 'category').toString(),
      color: (json['color'] ?? '#6C63FF').toString(),
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'].toString())
          : null,
    );
  }

  /// Mengonversi objek ke Map untuk payload insert ke Supabase.
  Map<String, dynamic> toJson() {
    return {
      'name': name.trim(),
      'icon': icon,
      'color': color,
    };
  }

  /// Mengonversi objek lengkap beserta `id` dan `created_at` untuk cache lokal.
  Map<String, dynamic> toCacheMap() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'color': color,
      'created_at': createdAt?.toIso8601String(),
    };
  }

  CategoryModel copyWith({
    String? id,
    String? name,
    String? icon,
    String? color,
    DateTime? createdAt,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
