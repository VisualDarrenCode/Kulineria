import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../models/culinary.dart';
import '../../providers/culinary_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../widgets/culinary_list_tile.dart';
import '../detail/detail_screen.dart';
import 'filter_sheet.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final results = context.select<CulinaryProvider, List<Culinary>>(
      (c) => c.searchResults,
    );
    return SafeArea(
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => showModalBottomSheet<bool>(
                context: context,
                isScrollControlled: true,
                builder: (_) => const FilterSheet(),
              ),
              child: const Text(AppStrings.filterButton),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: results.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final dish = results[i];
                return CulinaryListTile(
                  key: ValueKey(dish.id),
                  culinary: dish,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => DetailScreen(culinaryId: dish.id),
                    ),
                  ),
                  onToggleFavorite: () =>
                      context.read<FavoritesProvider>().toggleFavorite(dish.id),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
