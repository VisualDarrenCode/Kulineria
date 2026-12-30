import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../models/culinary.dart';
import '../../../providers/favorites_provider.dart';
import '../../../widgets/culinary_image.dart';

/// Featured culinary hero card used in HomeScreen's horizontal carousel.
class HeroFeaturedCard extends StatelessWidget {
  const HeroFeaturedCard({
    super.key,
    required this.culinary,
    required this.onTap,
    required this.onToggleFavorite,
  });

  final Culinary culinary;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return AppTheme.cardContainer(
      context: context,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CulinaryImage(imagePath: culinary.image, cacheWidth: 720),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    palette.bg.withValues(alpha: 0.05),
                    AppColors.black.withValues(alpha: 0.78),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: palette.alt,
                  borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.star_rounded, size: 14, color: palette.onAlt),
                    const SizedBox(width: 4),
                    Text(
                      'Pilihan · ${culinary.rating.toStringAsFixed(1)}',
                      style: textTheme.labelMedium?.copyWith(
                        color: palette.onAlt,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: Selector<FavoritesProvider, bool>(
                selector: (_, fav) => fav.isFavorite(culinary.id),
                builder: (context, isFavorite, _) {
                  return Material(
                    color: isFavorite ? palette.pill : palette.soft,
                    shape: const CircleBorder(),
                    child: InkWell(
                      onTap: onToggleFavorite,
                      customBorder: const CircleBorder(),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Icon(
                          isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          size: 20,
                          color: isFavorite ? palette.hi : palette.muted,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Positioned(
              left: 14,
              right: 14,
              bottom: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    culinary.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleLarge?.copyWith(
                      color: AppColors.porcelain,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: AppColors.sand,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${culinary.region}, ${culinary.province}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.sand,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
