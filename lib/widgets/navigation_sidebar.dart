import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NavigationSidebar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const NavigationSidebar({
    super.key,
    required this.navigationShell,
  });

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      color: const Color(0xFFEAE6E4),
      child: Column(
        children: [
          const SizedBox(height: 24),
          // Logo
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFF7B55F1),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF7B55F1).withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Center(
              child: Text(
                'n',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Outfit',
                ),
              ),
            ),
          ),
          const SizedBox(height: 36),
          // Sidebar Items
          Expanded(
            child: Column(
              children: [
                _SidebarItem(
                  icon: Icons.chat_bubble_outline_rounded,
                  activeIcon: Icons.chat_bubble_rounded,
                  isActive: navigationShell.currentIndex == 0,
                  onTap: () => _onTap(0),
                  tooltip: 'Messages',
                ),
                const SizedBox(height: 16),
                _SidebarItem(
                  icon: Icons.folder_open_outlined,
                  activeIcon: Icons.folder_rounded,
                  isActive: navigationShell.currentIndex == 1,
                  onTap: () => _onTap(1),
                  tooltip: 'Folders',
                ),
                const SizedBox(height: 16),
                _SidebarItem(
                  icon: Icons.contact_mail_outlined,
                  activeIcon: Icons.contact_mail_rounded,
                  isActive: navigationShell.currentIndex == 2,
                  onTap: () => _onTap(2),
                  tooltip: 'Contacts',
                ),
              ],
            ),
          ),
          // Bottom Items
          _SidebarItem(
            icon: Icons.settings_outlined,
            activeIcon: Icons.settings,
            isActive: false,
            onTap: () {},
            tooltip: 'Settings',
          ),
          const SizedBox(height: 12),
          _SidebarItem(
            icon: Icons.apps_rounded,
            activeIcon: Icons.apps_rounded,
            isActive: false,
            onTap: () {},
            tooltip: 'All Apps',
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatefulWidget {
  final IconData icon;
  final IconData activeIcon;
  final bool isActive;
  final VoidCallback onTap;
  final String tooltip;

  const _SidebarItem({
    required this.icon,
    required this.activeIcon,
    required this.isActive,
    required this.onTap,
    required this.tooltip,
  });

  @override
  State<_SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<_SidebarItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final activeColor = const Color(0xFF2A2725);
    final inactiveColor = const Color(0xFF7A7572);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: Tooltip(
        message: widget.tooltip,
        preferBelow: false,
        verticalOffset: 24,
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: widget.isActive
                  ? Colors.white.withOpacity(0.9)
                  : (_isHovered ? Colors.white.withOpacity(0.4) : Colors.transparent),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              widget.isActive ? widget.activeIcon : widget.icon,
              color: widget.isActive ? activeColor : (_isHovered ? activeColor : inactiveColor),
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}
