import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/category_model.dart';
import '../providers/category_provider.dart';
import '../utils/validators.dart';
import '../widgets/empty_view.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';

/// Layar daftar kategori dan form tambah kategori baru.
class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final provider = context.read<CategoryProvider>();
      if (provider.items.isEmpty) {
        provider.fetchCategories();
      }
    });
  }

  Future<void> _showAddCategoryDialog() async {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController();
    String selectedIcon = CategoryModel.availableIcons.keys.first;
    String selectedColor = CategoryModel.availableColors.first;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              title: const Text('Tambah Kategori'),
              content: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        controller: nameController,
                        autofocus: true,
                        decoration: const InputDecoration(
                          labelText: 'Nama Kategori',
                          hintText: 'Contoh: Kesehatan',
                        ),
                        validator: Validators.categoryName,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Pilih Ikon',
                        style: Theme.of(ctx).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: CategoryModel.availableIcons.entries.map((e) {
                          final isSelected = e.key == selectedIcon;
                          return ChoiceChip(
                            label: Icon(e.value, size: 20),
                            selected: isSelected,
                            onSelected: (_) {
                              setDialogState(() => selectedIcon = e.key);
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Pilih Warna',
                        style: Theme.of(ctx).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: CategoryModel.availableColors.map((hex) {
                          final color = CategoryModel.colorFor(hex);
                          final isSelected = hex == selectedColor;
                          return InkWell(
                            onTap: () {
                              setDialogState(() => selectedColor = hex);
                            },
                            customBorder: const CircleBorder(),
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: color,
                                shape: BoxShape.circle,
                                border: isSelected
                                    ? Border.all(
                                        color: Theme.of(ctx)
                                            .colorScheme
                                            .onSurface,
                                        width: 2.5,
                                      )
                                    : null,
                              ),
                              child: isSelected
                                  ? const Icon(
                                      Icons.check,
                                      size: 16,
                                      color: Colors.white,
                                    )
                                  : null,
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('Batal'),
                ),
                FilledButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      Navigator.pop(ctx, true);
                    }
                  },
                  child: const Text('Simpan'),
                ),
              ],
            );
          },
        );
      },
    );

    final name = nameController.text.trim();
    nameController.dispose();

    if (confirmed != true || !mounted) return;

    final provider = context.read<CategoryProvider>();
    final success = await provider.addCategory(
      CategoryModel(
        id: '',
        name: name,
        icon: selectedIcon,
        color: selectedColor,
      ),
    );

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? 'Kategori "$name" berhasil ditambahkan.'
              : (provider.errorMessage ?? 'Gagal menambahkan kategori.'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CategoryProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kategori'),
      ),
      body: _buildBody(context, provider),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: provider.isSubmitting ? null : _showAddCategoryDialog,
        icon: const Icon(Icons.add),
        label: const Text('Kategori'),
      ),
    );
  }

  Widget _buildBody(BuildContext context, CategoryProvider provider) {
    if (provider.status == ViewStatus.loading && provider.items.isEmpty) {
      return const LoadingView(message: 'Memuat kategori...');
    }

    if (provider.status == ViewStatus.error && provider.items.isEmpty) {
      return ErrorView(
        message: provider.errorMessage ?? 'Gagal memuat kategori.',
        onRetry: provider.fetchCategories,
      );
    }

    if (provider.items.isEmpty) {
      return RefreshIndicator(
        onRefresh: provider.fetchCategories,
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: const EmptyView(
                icon: Icons.category_outlined,
                title: 'Belum ada kategori',
                subtitle: 'Tambahkan kategori baru untuk mengelompokkan transaksi.',
              ),
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: provider.fetchCategories,
      child: Column(
        children: [
          if (provider.isOffline)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: Theme.of(context).colorScheme.tertiaryContainer,
              child: Text(
                'Mode offline — menampilkan kategori dari cache lokal',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onTertiaryContainer,
                    ),
              ),
            ),
          Expanded(
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
              itemCount: provider.items.length,
              itemBuilder: (context, index) {
                final cat = provider.items[index];
                final color = CategoryModel.colorFor(cat.color);
                final icon = CategoryModel.iconFor(cat.icon);
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: color.withValues(alpha: 0.16),
                      foregroundColor: color,
                      child: Icon(icon),
                    ),
                    title: Text(
                      cat.name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
