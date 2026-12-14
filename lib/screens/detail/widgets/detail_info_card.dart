import 'package:material_ui/material_ui.dart';

import '../../../core/constants/strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../models/culinary.dart';

/// [DetailInfoCard] adalah widget kartu informatif yang menampilkan
/// detail asal daerah, wilayah (island), kategori, dan karakteristik kuliner.
class DetailInfoCard extends StatelessWidget {
  const DetailInfoCard({super.key, required this.culinary});

  final Culinary culinary;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return AppTheme.cardContainer(
      context: context,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.infoTitle,
              style: textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            // Baris Asal Daerah (Region & Province)
            _buildRow(
              context,
              icon: Icons.location_on_outlined,
              label: AppStrings.originTitle,
              value: culinary.fullOrigin,
            ),
            const Divider(height: 24),
            // Baris Wilayah / Kepulauan (Island)
            _buildRow(
              context,
              icon: Icons.map_outlined,
              label: AppStrings.islandLabel,
              value: culinary.island,
            ),
            const Divider(height: 24),
            // Baris Kategori Makanan
            _buildRow(
              context,
              icon: Icons.category_outlined,
              label: AppStrings.categoryLabel,
              value: culinary.category,
            ),
            // Karakteristik rasa/tekstur jika tersedia
            if (culinary.characteristics.isNotEmpty) ...[
              const Divider(height: 24),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.spa_outlined, size: 20, color: palette.muted),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Karakteristik',
                          style: textTheme.bodySmall?.copyWith(
                            color: palette.muted,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: culinary.characteristics
                              .map(
                                (c) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: palette.soft,
                                    borderRadius: BorderRadius.circular(
                                      AppTheme.radiusPill,
                                    ),
                                  ),
                                  child: Text(
                                    c,
                                    style: textTheme.labelMedium?.copyWith(
                                      color: palette.text,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Helper untuk membangun baris informasi berikon.
  Widget _buildRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(icon, size: 20, color: palette.muted),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: textTheme.bodySmall?.copyWith(color: palette.muted),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
