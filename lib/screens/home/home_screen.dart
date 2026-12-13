import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../providers/culinary_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenSearch});

  final VoidCallback onOpenSearch;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CulinaryProvider>();
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (provider.errorMessage != null && provider.allItems.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(provider.errorMessage!),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: provider.loadCatalog,
              child: const Text(AppStrings.retry),
            ),
          ],
        ),
      );
    }
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            AppStrings.exploreTitle,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          Text(AppStrings.dishCount(provider.allItems.length)),
          for (final dish in provider.allItems)
            ListTile(title: Text(dish.name), subtitle: Text(dish.fullOrigin)),
        ],
      ),
    );
  }
}
