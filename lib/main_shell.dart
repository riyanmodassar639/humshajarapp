import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'poet_screen.dart';
import 'contact_screen.dart';

/// Main navigation shell with a compact icon-only bottom navigation bar.
/// Tabs (in RTL order, Book is default):
///   0: Book (Home)
///   1: Search & Bookmarks
///   2: Poet Profile & Back Cover Tribute
///   3: Contact (Poet, Publisher, Developer)
class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;

  static const _pages = [
    HomeScreen(),
    SearchScreen(),
    PoetScreen(),
    ContactScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: _CompactIconNavBar(
        currentIndex: _currentIndex,
        onSelect: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}

class _CompactIconNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onSelect;

  const _CompactIconNavBar({
    required this.currentIndex,
    required this.onSelect,
  });

  static const _items = [
    (
      activeIcon: Icons.menu_book_rounded,
      inactiveIcon: Icons.menu_book_outlined,
      tooltip: 'کتاب',
    ),
    (
      activeIcon: Icons.search_rounded,
      inactiveIcon: Icons.search_outlined,
      tooltip: 'تلاش اور پسندیدہ',
    ),
    (
      activeIcon: Icons.person_rounded,
      inactiveIcon: Icons.person_outline_rounded,
      tooltip: 'تعارفِ شاعر',
    ),
    (
      activeIcon: Icons.contact_mail_rounded,
      inactiveIcon: Icons.contact_mail_outlined,
      tooltip: 'رابطہ',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.paper,
        border: const Border(
          top: BorderSide(color: AppColors.border, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 56,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(_items.length, (index) {
              final item = _items[index];
              final selected = index == currentIndex;
              return Tooltip(
                message: item.tooltip,
                child: InkResponse(
                  onTap: () => onSelect(index),
                  radius: 26,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOutCubic,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.primary.withValues(alpha: 0.11)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          selected ? item.activeIcon : item.inactiveIcon,
                          size: 24,
                          color:
                              selected ? AppColors.primary : AppColors.inkSoft,
                        ),
                        const SizedBox(height: 3),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          width: selected ? 5 : 0,
                          height: 4,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
