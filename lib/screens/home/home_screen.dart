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

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenSearch});

  final VoidCallback onOpenSearch;

  @override
Widget build(BuildContext context) {
  final provider = context.watch<CulinaryProvider>();
  if (provider.isLoading) {
    return const Center(child: CircularProgressIndicator());
  }
  final items = provider.homeItems;
  return SafeArea(
    child: GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 0.78,
      ),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final dish = items[i];
        return CulinaryCard(
          key: ValueKey(dish.id),
          culinary: dish,
          onTap: () => showAppToast(context, dish.name),
          onToggleFavorite: () =>
              context.read<FavoritesProvider>().toggleFavorite(dish.id),
        );
      },
    ),
  );
}
}