import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../providers/favorites_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key, required this.onExploreTap});

  final VoidCallback onExploreTap;

  @override
  Widget build(BuildContext context) {
    final favs = context.watch<FavoritesProvider>();
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppStrings.favoritesCount(favs.count)),
            FilledButton(
              onPressed: () => favs.toggleFavorite('rendang'),
              child: const Text('Uji: toggle rendang'),
            ),
          ],
        ),
      ),
    );
  }
}
