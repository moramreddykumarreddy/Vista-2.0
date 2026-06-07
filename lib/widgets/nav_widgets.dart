import 'package:flutter/material.dart';
import '../config/app_colors.dart';
import '../config/app_typography.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const List<_NavItem> _items = [
    _NavItem(Icons.home_outlined, Icons.home_outlined, 'Home'),
    _NavItem(Icons.explore_outlined, Icons.explore_outlined, 'Explore'),
    _NavItem(Icons.confirmation_num_outlined, Icons.confirmation_num_outlined, 'Tickets'),
    _NavItem(Icons.celebration_outlined, Icons.celebration_outlined, 'Events'),
    _NavItem(Icons.person_outline_rounded, Icons.person_outline_rounded, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final Color navBgColor = const Color(0xFF13261B); // Dark Forest Green as in reference image

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: navBgColor,
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(
            _items.length,
            (i) => _NavButton(
              item: _items[i],
              isActive: currentIndex == i,
              onTap: () => onTap(i),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData activeIcon;
  final IconData inactiveIcon;
  final String label;
  const _NavItem(this.activeIcon, this.inactiveIcon, this.label);
}

class _NavButton extends StatelessWidget {
  final _NavItem item;
  final bool isActive;
  final VoidCallback onTap;

  const _NavButton({
    required this.item,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = const Color(0xFF81C784); // Light green/yellowish for active item
    final inactiveColor = const Color(0xFF536E5E); // Muted dark green-gray for inactive item

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF213B2B) : Colors.transparent, // Active container background
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isActive ? item.activeIcon : item.inactiveIcon,
              color: isActive ? activeColor : inactiveColor,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              item.label,
              style: TextStyle(
                color: isActive ? activeColor : inactiveColor,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;
  final List<Widget>? actions;
  final Widget? leading;
  final bool transparent;
  final Color? backgroundColor;
  final Color? titleColor;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBack = true,
    this.actions,
    this.leading,
    this.transparent = false,
    this.backgroundColor,
    this.titleColor,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = backgroundColor ??
        (transparent ? Colors.transparent : (isDark ? AppColors.surfaceDark : Colors.white));
    final fgColor = titleColor ?? (isDark || transparent ? Colors.white : AppColors.textDark);

    return AppBar(
      backgroundColor: bgColor,
      elevation: transparent ? 0 : 0,
      centerTitle: true,
      leading: showBack
          ? (leading ??
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: (isDark ? Colors.white.withOpacity(0.1) : AppColors.background),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: fgColor),
                ),
              ))
          : leading,
      title: Text(
        title,
        style: AppTypography.textTheme.titleLarge?.copyWith(color: fgColor),
      ),
      actions: actions,
    );
  }
}
