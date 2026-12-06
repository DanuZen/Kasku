import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/category_model.dart';
import '../models/transaction_model.dart';
import '../providers/category_provider.dart';
import '../providers/transaction_provider.dart';
import '../routes/app_routes.dart';
import '../utils/formatters.dart';
import '../widgets/empty_view.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';

/// Layar utama Beranda: ringkasan saldo, filter, dan daftar transaksi.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadInitialData();
    });
  }

  Future<void> _loadInitialData() async {
    if (!mounted) return;
    final txProvider = context.read<TransactionProvider>();
    final catProvider = context.read<CategoryProvider>();
    await Future.wait([
      catProvider.fetchCategories(),
      txProvider.fetchTransactions(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final txProvider = context.watch<TransactionProvider>();
    final catProvider = context.watch<CategoryProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'KasKu',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Kategori',
            icon: const Icon(Icons.category_outlined),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.categories);
            },
          ),
          IconButton(
            tooltip: 'Pengaturan',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.settings);
            },
          ),
        ],
      ),
      body: _buildBody(context, txProvider, catProvider),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.transactionForm);
        },
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    TransactionProvider txProvider,
    CategoryProvider catProvider,
  ) {
    if (txProvider.status == ViewStatus.loading &&
        txProvider.allItems.isEmpty) {
      return const LoadingView(message: 'Memuat transaksi...');
    }

    if (txProvider.status == ViewStatus.error && txProvider.allItems.isEmpty) {
      return ErrorView(
        message: txProvider.errorMessage ?? 'Gagal memuat transaksi.',
        onRetry: _loadInitialData,
      );
    }

    final filterSection = _FilterBar(
      categories: catProvider.items,
      availableMonths: txProvider.availableMonths,
      selectedCategoryId: txProvider.selectedCategoryId,
      selectedMonthKey: txProvider.selectedMonthKey,
      onCategoryChanged: txProvider.setCategoryFilter,
      onMonthChanged: txProvider.setMonthFilter,
      onClear: txProvider.clearFilters,
    );

    final summarySection = SummaryCard(
      balance: txProvider.balance,
      income: txProvider.totalIncome,
      expense: txProvider.totalExpense,
    );

    final listSection = _buildTransactionList(context, txProvider);

    return ResponsiveLayout(
      mobile: Column(
        children: [
          if (txProvider.isOffline) const _OfflineBanner(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: summarySection,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: filterSection,
          ),
          Expanded(child: listSection),
        ],
      ),
      wide: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 340,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (txProvider.isOffline) ...[
                    const _OfflineBanner(),
                    const SizedBox(height: 12),
                  ],
                  summarySection,
                  const SizedBox(height: 12),
                  filterSection,
                ],
              ),
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: listSection),
        ],
      ),
    );
  }

  Widget _buildTransactionList(
    BuildContext context,
    TransactionProvider txProvider,
  ) {
    final items = txProvider.items;

    return RefreshIndicator(
      onRefresh: _loadInitialData,
      child: items.isEmpty
          ? LayoutBuilder(
              builder: (context, constraints) {
                final hasFilter =
                    (txProvider.selectedCategoryId?.isNotEmpty ?? false) ||
                        (txProvider.selectedMonthKey?.isNotEmpty ?? false);
                return SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: EmptyView(
                      title: hasFilter
                          ? 'Tidak ada transaksi yang cocok'
                          : 'Belum ada transaksi',
                      subtitle: hasFilter
                          ? 'Coba ubah atau reset filter kategori dan bulan.'
                          : 'Tekan tombol "+ Tambah" untuk mencatat pemasukan atau pengeluaran.',
                      actionLabel: hasFilter ? 'Reset Filter' : null,
                      onAction: hasFilter ? txProvider.clearFilters : null,
                    ),
                  ),
                );
              },
            )
          : ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final TransactionModel tx = items[index];
                return TransactionTile(
                  transaction: tx,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.transactionDetail,
                      arguments: tx.id,
                    );
                  },
                );
              },
            ),
    );
  }
}

class _OfflineBanner extends StatelessWidget {
  const _OfflineBanner();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: colorScheme.tertiaryContainer,
      child: Row(
        children: [
          Icon(
            Icons.wifi_off_rounded,
            size: 18,
            color: colorScheme.onTertiaryContainer,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Mode offline — menampilkan data cache lokal',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colorScheme.onTertiaryContainer,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.categories,
    required this.availableMonths,
    required this.selectedCategoryId,
    required this.selectedMonthKey,
    required this.onCategoryChanged,
    required this.onMonthChanged,
    required this.onClear,
  });

  final List<CategoryModel> categories;
  final List<String> availableMonths;
  final String? selectedCategoryId;
  final String? selectedMonthKey;
  final ValueChanged<String?> onCategoryChanged;
  final ValueChanged<String?> onMonthChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final safeCategory = categories.any((c) => c.id == selectedCategoryId)
        ? selectedCategoryId
        : null;
    final safeMonth = availableMonths.contains(selectedMonthKey)
        ? selectedMonthKey
        : null;
    final hasFilter = safeCategory != null || safeMonth != null;

    return Row(
      children: [
        Expanded(
          child: DropdownButtonFormField<String?>(
            initialValue: safeCategory,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Kategori',
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              isDense: true,
            ),
            items: [
              const DropdownMenuItem<String?>(
                value: null,
                child: Text('Semua', overflow: TextOverflow.ellipsis),
              ),
              ...categories.map(
                (c) => DropdownMenuItem<String?>(
                  value: c.id,
                  child: Text(c.name, overflow: TextOverflow.ellipsis),
                ),
              ),
            ],
            onChanged: onCategoryChanged,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: DropdownButtonFormField<String?>(
            initialValue: safeMonth,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Bulan',
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              isDense: true,
            ),
            items: [
              const DropdownMenuItem<String?>(
                value: null,
                child: Text('Semua', overflow: TextOverflow.ellipsis),
              ),
              ...availableMonths.map((key) {
                final parsed = Formatters.parseMonthKey(key);
                final label =
                    parsed != null ? Formatters.monthYear(parsed) : key;
                return DropdownMenuItem<String?>(
                  value: key,
                  child: Text(label, overflow: TextOverflow.ellipsis),
                );
              }),
            ],
            onChanged: onMonthChanged,
          ),
        ),
        if (hasFilter) ...[
          const SizedBox(width: 4),
          IconButton(
            tooltip: 'Reset filter',
            icon: const Icon(Icons.close),
            onPressed: onClear,
          ),
        ],
      ],
    );
  }
}
