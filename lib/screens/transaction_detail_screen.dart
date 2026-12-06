import 'package:flutter/material.dart';

/// Layar Detail Transaksi. Diimplementasikan lengkap pada Fase 2.
class TransactionDetailScreen extends StatelessWidget {
  const TransactionDetailScreen({super.key, required this.transactionId});

  final String transactionId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Transaksi')),
    );
  }
}
