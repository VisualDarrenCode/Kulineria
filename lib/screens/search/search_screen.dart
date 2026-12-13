import 'package:flutter/material.dart';

import '../../core/constants/strings.dart';
import '../../widgets/category_chip.dart';

/// STUB: akan ditimpa Orang 4.
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: CategoryChip(
          label: AppStrings.navSearch,
          selected: true,
          onTap: () {},
        ),
      ),
    );
  }
}