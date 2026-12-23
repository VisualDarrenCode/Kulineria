import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_toast.dart';
import '../../models/culinary.dart';
import '../../providers/auth_provider.dart';
import '../../providers/culinary_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/culinary_card.dart';
import '../../widgets/culinary_image.dart';
import '../../widgets/empty_state.dart';
import '../detail/detail_screen.dart';
import '../profile/profile_screen.dart';
import '../search/filter_sheet.dart';

/// Home screen ("Beranda") with hero featured card and 2-column Nusantara grid.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenSearch});

  final VoidCallback onOpenSearch;

  String _greetingText(String firstName) {
    final hour = DateTime.now().hour;
    final String salutation;
    if (hour >= 4 && hour < 11) {
      salutation = 'Selamat pagi';
    } else if (hour >= 11 && hour < 15) {
      salutation = 'Selamat siang';
    } else if (hour >= 15 && hour < 18) {
      salutation = 'Selamat sore';
    } else {
      salutation = 'Selamat malam';
    }
    return '$salutation, $firstName';
  }

  Future<void> _openFilterSheet(BuildContext context) async {
    final applied = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const FilterSheet(),
    );
    if (applied == true && context.mounted) {
      onOpenSearch();
    }
  }

  Future<void> _toggleFav(BuildContext context, Culinary dish) async {
    final added = await context.read<FavoritesProvider>().toggleFavorite(
      dish.id,
    );
    if (!context.mounted) return;
    showAppToast(
      context,
      added ? AppStrings.favoriteAddedToast : AppStrings.favoriteRemovedToast,
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final auth = context.watch<AuthProvider>();
    final theme = context.watch<ThemeProvider>();
    final catalog = context.watch<CulinaryProvider>();
    final favorites = context.watch<FavoritesProvider>();

    final String firstName = auth.profile?.firstName ?? 'Teman';
    final String initials = auth.profile?.initials ?? 'KU';

    if (catalog.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (catalog.errorMessage != null) {
      return EmptyState(
        icon: Icons.error_outline_rounded,
        title: AppStrings.homeEmptyTitle,
        message: catalog.errorMessage!,
        actionLabel: AppStrings.retry,
        onAction: catalog.loadCatalog,
      );
    }

    final featured = catalog.featuredItems;
    final items = catalog.homeItems;

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          PinnedHeaderSliver(
            child: ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                child: Container(
                  color: palette.bg.withValues(alpha: 0.82),
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _greetingText(firstName),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.headlineSmall,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              AppStrings.homeSubtitle,
                              style: textTheme.bodyMedium?.copyWith(
                                color: palette.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: theme.toggleTheme,
                        tooltip: theme.isDark ? 'Mode Terang' : 'Mode Gelap',
                        style: IconButton.styleFrom(
                          backgroundColor: palette.soft,
                          shape: const CircleBorder(),
                        ),
                        icon: Icon(
                          theme.isDark
                              ? Icons.light_mode_outlined
                              : Icons.dark_mode_outlined,
                          color: palette.text,
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const ProfileScreen(),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(
                          AppTheme.radiusPill,
                        ),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            CircleAvatar(
                              radius: 21,
                              backgroundColor: palette.alt,
                              foregroundColor: palette.onAlt,
                              child: Text(
                                initials,
                                style: textTheme.titleSmall?.copyWith(
                                  color: palette.onAlt,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: Container(
                                width: 11,
                                height: 11,
                                decoration: BoxDecoration(
                                  color: palette.hi,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: palette.bg,
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 6, 20, 16),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  Expanded(
                    child: Material(
                      color: palette.soft,
                      shape: const StadiumBorder(),
                      child: InkWell(
                        onTap: onOpenSearch,
                        customBorder: const StadiumBorder(),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 13,
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.search_rounded, color: palette.muted),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  AppStrings.searchBarHint,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: palette.muted,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed: () => _openFilterSheet(context),
                    tooltip: AppStrings.filterButton,
                    style: IconButton.styleFrom(
                      backgroundColor: palette.soft,
                      minimumSize: const Size(48, 48),
                      shape: const CircleBorder(),
                    ),
                    icon: Icon(Icons.tune_rounded, color: palette.text),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: AppStrings.categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = AppStrings.categories[index];
                  return CategoryChip(
                    label: cat,
                    selected: catalog.homeCategory == cat,
                    onTap: () => catalog.setHomeCategory(cat),
                  );
                },
              ),
            ),
          ),
          if (featured.isNotEmpty) ...[
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
              sliver: SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(AppStrings.featuredTitle, style: textTheme.titleLarge),
                    TextButton(
                      onPressed: () {
                        catalog.resetSearchAndFilters();
                        onOpenSearch();
                      },
                      child: const Text(AppStrings.seeAll),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 208,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: featured.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 14),
                  itemBuilder: (context, index) {
                    final dish = featured[index];
                    return SizedBox(
                      width: MediaQuery.of(context).size.width * 0.80 > 340
                          ? 340
                          : MediaQuery.of(context).size.width * 0.80,
                      child: _HeroFeaturedCard(
                        culinary: dish,
                        isFavorite: favorites.isFavorite(dish.id),
                        onTap: () => _openDetail(context, dish),
                        onToggleFavorite: () => _toggleFav(context, dish),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
            sliver: SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(AppStrings.exploreTitle, style: textTheme.titleLarge),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: palette.soft,
                      borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                    ),
                    child: Text(
                      AppStrings.dishCount(items.length),
                      style: textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: palette.hi,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (items.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyState(
                icon: Icons.restaurant_menu_rounded,
                title: AppStrings.homeEmptyTitle,
                message: AppStrings.homeEmptyMessage,
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              sliver: SliverLayoutBuilder(
                builder: (context, constraints) {
                  final int crossAxisCount = constraints.crossAxisExtent >= 620
                      ? 3
                      : 2;
                  return SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.78,
                    ),
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final dish = items[index];
                      return CulinaryCard(
                        culinary: dish,
                        isFavorite: favorites.isFavorite(dish.id),
                        onTap: () => _openDetail(context, dish),
                        onToggleFavorite: () => _toggleFav(context, dish),
                      );
                    }, childCount: items.length),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  void _openDetail(BuildContext context, Culinary dish) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DetailScreen(culinaryId: dish.id),
      ),
    );
  }
}

class _HeroFeaturedCard extends StatelessWidget {
  const _HeroFeaturedCard({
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

    return DecoratedBox(
      decoration: AppTheme.cardDecoration(context),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CulinaryImage(imagePath: culinary.image),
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
                child: Material(
                  color: Color.alphaBlend(
                    isFavorite ? palette.pill : palette.soft,
                    palette.surface,
                  ),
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
                        color: isFavorite ? palette.onPill : palette.muted,
                      ),
                    ),
                  ),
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
      ),
    );
  }
}
