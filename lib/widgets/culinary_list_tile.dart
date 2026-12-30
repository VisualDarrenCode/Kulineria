import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/culinary.dart';
import 'culinary_image.dart';

/// Horizontal row card used on Search and Favorites screens.
class CulinaryListTile extends StatelessWidget {
  const CulinaryListTile({
    super.key,
    required this.culinary,
    required this.isFavorite,
    required this.onTap,
    required this.onToggleFavorite,
  });

  final Culinary culinary;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final String primaryTag = culinary.characteristics.isNotEmpty
        ? culinary.characteristics.first
        : culinary.category;

    return DecoratedBox(
      decoration: AppTheme.cardDecoration(context),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                CulinaryImage(
                  imagePath: culinary.image,
                  width: 82,
                  height: 82,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        culinary.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleMedium?.copyWith(fontSize: 16),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 14,
                            color: palette.muted,
                          ),
                          const SizedBox(width: 3),
                          Expanded(
                            child: Text(
                              '${culinary.region}, ${culinary.province}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodySmall,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: palette.soft,
                              borderRadius: BorderRadius.circular(
                                AppTheme.radiusPill,
                              ),
                            ),
                            child: Text(
                              primaryTag,
                              style: textTheme.labelMedium?.copyWith(
                                fontSize: 11.5,
                                color: palette.text,
                              ),
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.star_rounded,
                                size: 14,
                                color: palette.star,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                culinary.rating.toStringAsFixed(1),
                                style: textTheme.labelMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onToggleFavorite,
                  style: IconButton.styleFrom(
                    backgroundColor: isFavorite ? palette.pill : palette.soft,
                    shape: const CircleBorder(),
                  ),
                  icon: Icon(
                    isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: isFavorite ? palette.onPill : palette.muted,
                  ),
                  tooltip: isFavorite ? 'Hapus favorit' : 'Simpan favorit',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
