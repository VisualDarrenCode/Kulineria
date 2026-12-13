import 'package:flutter/material.dart';

import '../../core/constants/strings.dart';

/// STUB: akan ditimpa Orang 4.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key, required this.onExploreTap});

  final VoidCallback onExploreTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: TextButton(
          onPressed: onExploreTap,
          child: const Text(AppStrings.navFavorites),
        ),
      ),
    );
  }
}