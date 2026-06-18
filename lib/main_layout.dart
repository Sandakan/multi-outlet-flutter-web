import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'widgets/navigation_sidebar.dart';

class MainLayout extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainLayout({
    super.key,
    required this.navigationShell,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F5),
      body: Row(
        children: [
          NavigationSidebar(navigationShell: navigationShell),
          const VerticalDivider(width: 1, thickness: 1, color: Color(0xFFE5DEFF)),
          Expanded(
            child: navigationShell,
          ),
        ],
      ),
    );
  }
}
