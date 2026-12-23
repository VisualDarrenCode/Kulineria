import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';

/// Pill-shaped selectable chip styled after the Kulineria UI Kit.
class CategoryChip extends StatelessWidget {
  const CategoryChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color activeBg = isDark ? palette.hi : palette.alt;
    final Color activeFg = isDark ? palette.onHi : palette.onAlt;

    return Material(
      color: selected ? activeBg : palette.soft,
      shape: const StadiumBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 16,
                  color: selected ? activeFg : palette.muted,
                ),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: 13.5,
                  color: selected ? activeFg : palette.text,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
