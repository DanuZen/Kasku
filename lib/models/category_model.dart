import 'package:flutter/material.dart';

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

  /// Daftar ikon yang tersedia untuk kategori.
  static const Map<String, IconData> availableIcons = {
    'restaurant': Icons.restaurant,
    'directions_bus': Icons.directions_bus,
    'shopping_bag': Icons.shopping_bag,
    'school': Icons.school,
    'movie': Icons.movie,
    'payments': Icons.payments,
    'home': Icons.home,
    'local_hospital': Icons.local_hospital,
    'sports_esports': Icons.sports_esports,
    'savings': Icons.savings,
    'category': Icons.category,
  };

  /// Daftar warna hex standar untuk pilihan kategori baru.
  static const List<String> availableColors = [
    '#FF7043',
    '#42A5F5',
    '#AB47BC',
    '#26A69A',
    '#FFCA28',
    '#66BB6A',
    '#EC407A',
    '#5C6BC0',
    '#9E9E9E',
  ];

  static IconData iconFor(String? iconName) {
    return availableIcons[iconName] ?? Icons.category;
  }

  static Color colorFor(String? hex) {
    if (hex == null || hex.trim().isEmpty) return const Color(0xFF6C63FF);
    final clean = hex.replaceAll('#', '').trim();
    if (clean.length == 6) {
      final parsed = int.tryParse('FF$clean', radix: 16);
      if (parsed != null) return Color(parsed);
    }
    return const Color(0xFF6C63FF);
  }
}
