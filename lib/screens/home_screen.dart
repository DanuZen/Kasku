import 'package:flutter/material.dart';

/// Layar Beranda. Diimplementasikan pada Fase 2.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Beranda')),
    );
  }
}
