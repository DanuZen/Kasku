import 'package:flutter/material.dart';

import '../models/category_model.dart';
import '../models/transaction_model.dart';
import '../utils/formatters.dart';

/// Item baris transaksi untuk daftar di layar Beranda.
class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.transaction,
    required this.onTap,
  });

  final TransactionModel transaction;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final isIncome = transaction.type == TransactionType.income;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final incomeColor =
        isDark ? const Color(0xFF66BB6A) : const Color(0xFF1B873F);
    final amountColor = isIncome ? incomeColor : colorScheme.error;
    final prefix = isIncome ? '+ ' : '- ';

    final catColor = CategoryModel.colorFor(transaction.categoryColor);
    final catIcon = CategoryModel.iconFor(transaction.categoryIcon);
    final catName = transaction.categoryName ?? 'Tanpa kategori';

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: catColor.withValues(alpha: 0.16),
          foregroundColor: catColor,
          child: Icon(catIcon, size: 22),
        ),
        title: Text(
          transaction.title,
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          '$catName • ${Formatters.date(transaction.transactionDate)}',
          style: textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Text(
          '$prefix${Formatters.rupiah(transaction.amount)}',
          style: textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: amountColor,
          ),
        ),
      ),
    );
  }
}
