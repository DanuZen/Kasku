import 'package:flutter/material.dart';

/// Layar Pengaturan. Diimplementasikan pada Fase 2.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
    );
  }
}
