import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_toast.dart';
import '../../providers/culinary_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_toast.dart';
import '../../providers/culinary_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/culinary_list_tile.dart';
import '../../widgets/empty_state.dart';
import '../detail/detail_screen.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/culinary_list_tile.dart';
import '../../widgets/empty_state.dart';
import '../detail/detail_screen.dart';

/// Favorites screen ("Favorit") with category counts, sort toggle, and empty state.
class FavoritesScreen extends StatefulWidget {
/// Favorites screen ("Favorit") with category counts, sort toggle, and empty state.
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key, required this.onExploreTap});

  final VoidCallback onExploreTap;

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  String _selectedCategory = AppStrings.all;
  bool _newestFirst = true;

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  String _selectedCategory = AppStrings.all;
  bool _newestFirst = true;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final catalog = context.watch<CulinaryProvider>().allItems;
    final favorites = context.watch<FavoritesProvider>();

    final allFavDishes = favorites.resolveCulinaries(
      catalog,
      newestFirst: _newestFirst,
    );

    if (allFavDishes.isEmpty) {
      return SafeArea(
        bottom: false,
        child: EmptyState(
          icon: Icons.favorite_border_rounded,
          title: AppStrings.favoritesEmptyTitle,
          message: AppStrings.favoritesEmptyMessage,
          actionLabel: AppStrings.exploreCulinaryButton,
          onAction: widget.onExploreTap,
        ),
      );
    }

    final filtered = favorites.resolveCulinaries(
      catalog,
      category: _selectedCategory,
      newestFirst: _newestFirst,
    );

    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final catalog = context.watch<CulinaryProvider>().allItems;
    final favorites = context.watch<FavoritesProvider>();

    final allFavDishes = favorites.resolveCulinaries(
      catalog,
      newestFirst: _newestFirst,
    );

    if (allFavDishes.isEmpty) {
      return SafeArea(
        bottom: false,
        child: EmptyState(
          icon: Icons.favorite_border_rounded,
          title: AppStrings.favoritesEmptyTitle,
          message: AppStrings.favoritesEmptyMessage,
          actionLabel: AppStrings.exploreCulinaryButton,
          onAction: widget.onExploreTap,
        ),
      );
    }

    final filtered = favorites.resolveCulinaries(
      catalog,
      category: _selectedCategory,
      newestFirst: _newestFirst,
    );

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.favoritesTitle,
                        style: textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        AppStrings.favoritesCount(allFavDishes.length),
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() => _newestFirst = !_newestFirst);
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 38),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                  icon: Icon(
                    _newestFirst
                        ? Icons.arrow_downward_rounded
                        : Icons.arrow_upward_rounded,
                    size: 16,
                  ),
                  label: Text(_newestFirst ? AppStrings.sortNewest : 'Terlama'),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: AppStrings.categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = AppStrings.categories[index];
                final count = favorites.countForCategory(catalog, cat);
                return CategoryChip(
                  label: '$cat ($count)',
                  selected: _selectedCategory == cat,
                  onTap: () => setState(() => _selectedCategory = cat),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: palette.soft,
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline_rounded, size: 18, color: palette.hi),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      AppStrings.favoritesOfflineBanner,
                      style: textTheme.bodySmall?.copyWith(color: palette.text),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: filtered.isEmpty
                ? const EmptyState(
                    icon: Icons.category_outlined,
                    title: AppStrings.favoritesCategoryEmptyTitle,
                    message: AppStrings.favoritesCategoryEmptyMessage,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final dish = filtered[index];
                      return CulinaryListTile(
                        key: ValueKey(dish.id),
                        culinary: dish,
                        isFavorite: true,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => DetailScreen(culinaryId: dish.id),
                            ),
                          );
                        },
                        onToggleFavorite: () async {
                          await favorites.toggleFavorite(dish.id);
                          if (!context.mounted) return;
                          showAppToast(
                            context,
                            AppStrings.favoriteRemovedToast,
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
