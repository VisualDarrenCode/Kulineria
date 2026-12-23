import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_toast.dart';
import '../../providers/culinary_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/culinary_list_tile.dart';
import '../../widgets/empty_state.dart';
import '../detail/detail_screen.dart';
import 'filter_sheet.dart';

/// Search screen ("Cari Kuliner") supporting keyword search, category & region filters.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: context.read<CulinaryProvider>().searchQuery,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _setQuery(String value) {
    _controller.text = value;
    _controller.selection = TextSelection.collapsed(offset: value.length);
    context.read<CulinaryProvider>().setSearchQuery(value);
  }

  String _sortLabel(CulinarySort sort) {
    switch (sort) {
      case CulinarySort.relevance:
        return AppStrings.sortRelevance;
      case CulinarySort.rating:
        return AppStrings.sortRating;
      case CulinarySort.name:
        return AppStrings.sortName;
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final catalog = context.watch<CulinaryProvider>();
    final favorites = context.watch<FavoritesProvider>();
    final results = catalog.searchResults;

    final String countText = catalog.searchQuery.trim().isNotEmpty
        ? AppStrings.searchResultFor(results.length, catalog.searchQuery.trim())
        : AppStrings.searchResultAll(results.length);

    final pillBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppTheme.radiusPill),
      borderSide: BorderSide.none,
    );

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppStrings.searchTitle, style: textTheme.headlineSmall),
                OutlinedButton.icon(
                  onPressed: () {
                    showModalBottomSheet<bool>(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) => const FilterSheet(),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 38),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                  icon: Icon(
                    Icons.tune_rounded,
                    size: 18,
                    color: catalog.hasActiveFilters
                        ? palette.alt
                        : palette.text,
                  ),
                  label: Text(
                    AppStrings.filterButton,
                    style: textTheme.labelLarge?.copyWith(
                      color: catalog.hasActiveFilters
                          ? palette.alt
                          : palette.text,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: _controller,
              onChanged: catalog.setSearchQuery,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: AppStrings.searchInputHint,
                prefixIcon: const Icon(Icons.search_rounded),
                border: pillBorder,
                enabledBorder: pillBorder,
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                  borderSide: BorderSide(color: palette.hi, width: 1.5),
                ),
                suffixIcon: catalog.searchQuery.isNotEmpty
                    ? IconButton(
                        onPressed: () => _setQuery(''),
                        icon: const Icon(Icons.close_rounded),
                      )
                    : null,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: AppStrings.categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = AppStrings.categories[index];
                return CategoryChip(
                  label: cat,
                  selected: catalog.selectedCategory == cat,
                  onTap: () => catalog.setSelectedCategory(cat),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: AppStrings.islands.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final island = AppStrings.islands[index];
                return CategoryChip(
                  label: island,
                  selected: catalog.selectedIsland == island,
                  onTap: () => catalog.setSelectedIsland(island),
                );
              },
            ),
          ),
          if (catalog.searchQuery.trim().isEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
              child: Text(
                AppStrings.popularSearchesTitle,
                style: textTheme.labelLarge?.copyWith(color: palette.muted),
              ),
            ),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: AppStrings.popularSearches.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final term = AppStrings.popularSearches[index];
                  return ActionChip(
                    label: Text(term),
                    backgroundColor: palette.soft,
                    side: BorderSide.none,
                    shape: const StadiumBorder(),
                    onPressed: () => _setQuery(term),
                  );
                },
              ),
            ),
          ],
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 12, 6),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    countText,
                    style: textTheme.bodySmall?.copyWith(
                      color: palette.muted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                PopupMenuButton<CulinarySort>(
                  initialValue: catalog.sortBy,
                  onSelected: catalog.setSortBy,
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                      value: CulinarySort.relevance,
                      child: Text(AppStrings.sortRelevance),
                    ),
                    PopupMenuItem(
                      value: CulinarySort.rating,
                      child: Text(AppStrings.sortRating),
                    ),
                    PopupMenuItem(
                      value: CulinarySort.name,
                      child: Text(AppStrings.sortName),
                    ),
                  ],
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.sort_rounded, size: 18, color: palette.hi),
                        const SizedBox(width: 4),
                        Text(
                          _sortLabel(catalog.sortBy),
                          style: textTheme.labelLarge?.copyWith(
                            color: palette.hi,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? EmptyState(
                    icon: Icons.search_off_rounded,
                    title: AppStrings.searchEmptyTitle,
                    message: AppStrings.searchEmptyMessage,
                    actionLabel: AppStrings.resetFilter,
                    onAction: () {
                      _setQuery('');
                      catalog.resetSearchAndFilters();
                    },
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final dish = results[index];
                      return CulinaryListTile(
                        culinary: dish,
                        isFavorite: favorites.isFavorite(dish.id),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => DetailScreen(culinaryId: dish.id),
                            ),
                          );
                        },
                        onToggleFavorite: () async {
                          final added = await favorites.toggleFavorite(dish.id);
                          if (!context.mounted) return;
                          showAppToast(
                            context,
                            added
                                ? AppStrings.favoriteAddedToast
                                : AppStrings.favoriteRemovedToast,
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
