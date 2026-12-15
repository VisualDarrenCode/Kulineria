import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../providers/culinary_provider.dart';
import '../../core/utils/app_toast.dart';
import '../../providers/favorites_provider.dart';
import '../../widgets/culinary_card.dart';
import '../profile/profile_screen.dart';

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
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              tooltip: 'Profil saya',
              icon: const Icon(Icons.person_rounded),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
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
          ),
        ],
      ),
    );
  }
}
