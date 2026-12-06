import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/category_model.dart';
import '../models/transaction_model.dart';
import '../providers/transaction_provider.dart';
import '../routes/app_routes.dart';
import '../utils/formatters.dart';
import '../widgets/empty_view.dart';

/// Layar detail satu transaksi beserta aksi ubah dan hapus.
class TransactionDetailScreen extends StatelessWidget {
  const TransactionDetailScreen({super.key, required this.transactionId});

  final String transactionId;

  Future<void> _confirmDelete(BuildContext context, TransactionModel tx) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Transaksi?'),
        content: Text(
          'Transaksi "${tx.title}" sebesar ${Formatters.rupiah(tx.amount)} akan dihapus permanen.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Ya, Hapus'),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;

    final provider = context.read<TransactionProvider>();
    final success = await provider.deleteTransaction(tx.id);
    if (!context.mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaksi berhasil dihapus.')),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            provider.errorMessage ?? 'Gagal menghapus transaksi.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TransactionProvider>();
    final tx = provider.findById(transactionId);

    if (tx == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detail Transaksi')),
        body: const EmptyView(
          title: 'Transaksi tidak ditemukan',
          subtitle: 'Data mungkin sudah dihapus.',
        ),
      );
    }

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isIncome = tx.type == TransactionType.income;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final incomeColor =
        isDark ? const Color(0xFF66BB6A) : const Color(0xFF1B873F);
    final amountColor = isIncome ? incomeColor : colorScheme.error;
    final catColor = CategoryModel.colorFor(tx.categoryColor);
    final catIcon = CategoryModel.iconFor(tx.categoryIcon);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Transaksi'),
        actions: [
          IconButton(
            tooltip: 'Ubah',
            icon: const Icon(Icons.edit_outlined),
            onPressed: provider.isSubmitting
                ? null
                : () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.transactionForm,
                      arguments: tx,
                    );
                  },
          ),
          IconButton(
            tooltip: 'Hapus',
            icon: const Icon(Icons.delete_outline),
            onPressed:
                provider.isSubmitting ? null : () => _confirmDelete(context, tx),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: catColor.withValues(alpha: 0.16),
                      foregroundColor: catColor,
                      child: Icon(catIcon, size: 28),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      tx.title,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${isIncome ? '+' : '-'} ${Formatters.rupiah(tx.amount)}',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: amountColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Chip(
                      label: Text(tx.type.label),
                      side: BorderSide.none,
                      backgroundColor: amountColor.withValues(alpha: 0.12),
                      labelStyle: TextStyle(
                        color: amountColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.category_outlined),
                    title: const Text('Kategori'),
                    subtitle: Text(tx.categoryName ?? 'Tanpa kategori'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.calendar_today_outlined),
                    title: const Text('Tanggal'),
                    subtitle: Text(Formatters.fullDate(tx.transactionDate)),
                  ),
                  if (tx.note != null && tx.note!.trim().isNotEmpty) ...[
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.notes_outlined),
                      title: const Text('Catatan'),
                      subtitle: Text(tx.note!),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: provider.isSubmitting
                        ? null
                        : () => _confirmDelete(context, tx),
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Hapus'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: colorScheme.error,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: provider.isSubmitting
                        ? null
                        : () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.transactionForm,
                              arguments: tx,
                            );
                          },
                    icon: const Icon(Icons.edit_outlined),
                    label: const Text('Ubah'),
                  ),
                ),
              ],
            ),
          ],
        ),
          ),
        ),
      ),
    );
  }
}
