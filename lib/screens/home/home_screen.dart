import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../providers/theme_provider.dart';

/// STUB: akan ditimpa Orang 3.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenSearch});

  final VoidCallback onOpenSearch;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppStrings.navHome,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: context.read<ThemeProvider>().toggleTheme,
              child: const Text('Ganti tema'),
            ),
            TextButton(
              onPressed: onOpenSearch,
              child: const Text(AppStrings.navSearch),
            ),
          ],
        ),
      ),
    );
  }
}