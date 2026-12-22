import 'package:material_ui/material_ui.dart';
import '../core/theme/app_colors.dart';

class RioBottomNav extends StatelessWidget {
  const RioBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      decoration: BoxDecoration(
        color: dark ? AppColors.navySurface : Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x29000A1E),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _item(context, 0, Icons.home_rounded, 'Home'),
            _item(context, 1, Icons.bar_chart_rounded, 'Stats'),
            _item(context, 2, Icons.emoji_events_rounded, 'Ranks'),
            _item(context, 3, Icons.grid_view_rounded, 'IDNFLS'),
            _item(context, 4, Icons.settings_rounded, 'Settings'),
          ],
        ),
      ),
    );
  }

  Widget _item(BuildContext context, int i, IconData icon, String label) {
    final selected = i == currentIndex;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () => onTap(i),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.focusMint.withValues(alpha: 0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 22,
              color: selected
                  ? AppColors.focusMint
                  : AppColors.textSecondary(dark),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                color: selected
                    ? AppColors.focusMint
                    : AppColors.textSecondary(dark),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
