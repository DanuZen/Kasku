import 'package:flutter/material.dart';

import '../models/transaction_model.dart';

/// Layar Form Transaksi (Tambah / Ubah). Diimplementasikan lengkap pada Fase 2.
class TransactionFormScreen extends StatelessWidget {
  const TransactionFormScreen({super.key, this.initialTransaction});

  final TransactionModel? initialTransaction;

  @override
  Widget build(BuildContext context) {
    final isEdit = initialTransaction != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Ubah Transaksi' : 'Tambah Transaksi'),
      ),
    );
  }
}
