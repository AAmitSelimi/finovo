import 'dart:ui' show ImageFilter;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../design/siraj_tokens.dart';
import '../l10n/locale_controller.dart';

/// App shell with the five main tabs: HOME, QURAN, GEBET, LERNEN, PROFIL.
class SirajShell extends StatelessWidget {
  const SirajShell({super.key, required this.shell});
  final StatefulNavigationShell shell;

  void _go(int i) => shell.goBranch(i, initialLocation: i == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: shell,
      bottomNavigationBar: SirajBottomNav(index: shell.currentIndex, onSelect: _go),
    );
  }
}

class _NavItem {
  const _NavItem(this.icon, this.selectedIcon, this.label);
  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

class SirajBottomNav extends StatelessWidget {
  const SirajBottomNav({super.key, required this.index, required this.onSelect});
  final int index;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final l = context.l10n;
    final items = [
      _NavItem(Icons.home_outlined, Icons.home_rounded, l.navHome),
      _NavItem(Icons.menu_book_outlined, Icons.menu_book_rounded, l.navQuran),
      _NavItem(Icons.mosque_outlined, Icons.mosque, l.navPrayer),
      _NavItem(Icons.school_outlined, Icons.school_rounded, l.navLearn),
      _NavItem(Icons.person_outline_rounded, Icons.person_rounded, l.navProfile),
    ];
    final bar = Container(
      height: 72,
      decoration: BoxDecoration(
        color: t.navBackground,
        borderRadius: BorderRadius.circular(SirajRadius.l + 4),
        border: Border.all(color: t.border),
        boxShadow: t.glass ? null : [BoxShadow(color: t.shadow, blurRadius: 24, offset: const Offset(0, 8))],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++)
            Expanded(child: _NavButton(item: items[i], selected: i == index, onTap: () => onSelect(i))),
        ],
      ),
    );
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(12, 0, 12, 10),
      child: t.glass
          ? ClipRRect(
              borderRadius: BorderRadius.circular(SirajRadius.l + 4),
              child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18), child: bar),
            )
          : bar,
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({required this.item, required this.selected, required this.onTap});
  final _NavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final color = selected ? t.navOnSelected : t.navUnselected;
    return Semantics(
      selected: selected,
      button: true,
      label: item.label,
      child: InkWell(
        borderRadius: BorderRadius.circular(SirajRadius.m),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            color: selected ? t.navSelected : Colors.transparent,
            borderRadius: BorderRadius.circular(SirajRadius.m),
          ),
          child: ExcludeSemantics(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedScale(
                  scale: selected ? 1.08 : 1,
                  duration: const Duration(milliseconds: 220),
                  child: Icon(selected ? item.selectedIcon : item.icon, color: color, size: 24),
                ),
                const SizedBox(height: 2),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    item.label.toUpperCase(),
                    maxLines: 1,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: color,
                          fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
