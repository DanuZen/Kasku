import 'package:flutter/material.dart';

/// Pembungkus tata letak responsif untuk layar portrait (sempit) dan landscape/tablet (lebar).
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.mobile,
    required this.wide,
    this.breakpoint = 650,
  });

  final Widget mobile;
  final Widget wide;
  final double breakpoint;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= breakpoint) {
          return wide;
        }
        return mobile;
      },
    );
  }
}
