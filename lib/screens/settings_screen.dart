import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/theme_provider.dart';

/// Layar Pengaturan: pemilihan tema (Terang, Gelap, Sistem) dan info aplikasi.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final currentMode = themeProvider.themeMode;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Tampilan',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                _ThemeOptionTile(
                  title: 'Ikuti Sistem',
                  subtitle: 'Menyesuaikan tema perangkat',
                  icon: Icons.brightness_auto_outlined,
                  selected: currentMode == ThemeMode.system,
                  onTap: () => themeProvider.setThemeMode(ThemeMode.system),
                ),
                const Divider(height: 1),
                _ThemeOptionTile(
                  title: 'Mode Terang',
                  subtitle: 'Tampilan cerah untuk penggunaan siang hari',
                  icon: Icons.light_mode_outlined,
                  selected: currentMode == ThemeMode.light,
                  onTap: () => themeProvider.setThemeMode(ThemeMode.light),
                ),
                const Divider(height: 1),
                _ThemeOptionTile(
                  title: 'Mode Gelap',
                  subtitle: 'Lebih nyaman di lingkungan minim cahaya',
                  icon: Icons.dark_mode_outlined,
                  selected: currentMode == ThemeMode.dark,
                  onTap: () => themeProvider.setThemeMode(ThemeMode.dark),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Tentang Aplikasi',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          const Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.account_balance_wallet_outlined),
                  title: Text('KasKu'),
                  subtitle: Text('Pencatat Pemasukan & Pengeluaran (v1.0.0)'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.person_outline),
                  title: Text('Pengembang'),
                  subtitle: Text(
                    'Wira Fikri Ramadanu (23343023) — Informatika UNP',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ThemeOptionTile extends StatelessWidget {
  const _ThemeOptionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ListTile(
      onTap: onTap,
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Icon(
        selected ? Icons.radio_button_checked : Icons.radio_button_off,
        color: selected ? colorScheme.primary : colorScheme.outline,
      ),
    );
  }
}
