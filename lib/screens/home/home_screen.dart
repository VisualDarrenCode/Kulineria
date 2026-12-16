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
import '../../widgets/empty_state.dart';
import '../detail/detail_screen.dart';
import '../profile/profile_screen.dart';
import '../search/filter_sheet.dart';
import 'widgets/hero_featured_card.dart';
import 'widgets/home_header.dart';

/// Home screen ("Beranda") with frosted header, hero featured card, and 2-column grid.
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

  void _openDetail(BuildContext context, Culinary dish) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DetailScreen(culinaryId: dish.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    final firstName = context.select<AuthProvider, String>(
      (a) => a.profile?.firstName ?? 'Teman',
    );
    final initials = context.select<AuthProvider, String>(
      (a) => a.profile?.initials ?? 'KU',
    );
    final isDark = context.select<ThemeProvider, bool>((t) => t.isDark);

    final isLoading = context.select<CulinaryProvider, bool>(
      (c) => c.isLoading,
    );
    final errorMessage = context.select<CulinaryProvider, String?>(
      (c) => c.errorMessage,
    );
    final homeCategory = context.select<CulinaryProvider, String>(
      (c) => c.homeCategory,
    );
    final featured = context.select<CulinaryProvider, List<Culinary>>(
      (c) => c.featuredItems,
    );
    final items = context.select<CulinaryProvider, List<Culinary>>(
      (c) => c.homeItems,
    );

    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null) {
      return EmptyState(
        icon: Icons.error_outline_rounded,
        title: AppStrings.homeEmptyTitle,
        message: errorMessage,
        actionLabel: AppStrings.retry,
        onAction: context.read<CulinaryProvider>().loadCatalog,
      );
    }

    final double topInset = MediaQuery.paddingOf(context).top;

    return CustomScrollView(
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          delegate: FrostedHomeHeaderDelegate(
            height: topInset + 78,
            topPadding: topInset,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodyMedium?.copyWith(
                            color: palette.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: context.read<ThemeProvider>().toggleTheme,
                    tooltip: isDark ? 'Mode Terang' : 'Mode Gelap',
                    style: IconButton.styleFrom(backgroundColor: palette.soft),
                    icon: Icon(
                      isDark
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
                    customBorder: const CircleBorder(),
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
                              border: Border.all(color: palette.bg, width: 2),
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
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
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
                  selected: homeCategory == cat,
                  onTap: () =>
                      context.read<CulinaryProvider>().setHomeCategory(cat),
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
                      context.read<CulinaryProvider>().resetSearchAndFilters();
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
                    key: ValueKey(dish.id),
                    width: MediaQuery.sizeOf(context).width * 0.80 > 340
                        ? 340
                        : MediaQuery.sizeOf(context).width * 0.80,
                    child: HeroFeaturedCard(
                      culinary: dish,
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
                      key: ValueKey(dish.id),
                      culinary: dish,
                      onTap: () => _openDetail(context, dish),
                      onToggleFavorite: () => _toggleFav(context, dish),
                    );
                  }, childCount: items.length),
                );
              },
            ),
          ),
      ],
    );
  }
}