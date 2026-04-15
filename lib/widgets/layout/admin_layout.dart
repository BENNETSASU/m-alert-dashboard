// lib/widgets/layout/admin_layout.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'sidebar.dart';
import 'topbar.dart';

class AdminLayout extends ConsumerWidget {
  final Widget child;
  const AdminLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isWide = MediaQuery.of(context).size.width >= 900;

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            Sidebar(),
            Expanded(
              child: Column(
                children: [
                  const Topbar(),
                  Expanded(child: child),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      drawer: Drawer(child: Sidebar()),
      body: Column(
        children: [
          const Topbar(showMenuButton: true),
          Expanded(child: child),
        ],
      ),
    );
  }
}
