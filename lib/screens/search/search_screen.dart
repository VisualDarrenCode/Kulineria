import 'package:material_ui/material_ui.dart';

import '../../core/constants/strings.dart';
import 'filter_sheet.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: FilledButton(
          onPressed: () => showModalBottomSheet<bool>(
            context: context,
            isScrollControlled: true,
            builder: (_) => const FilterSheet(),
          ),
          child: const Text(AppStrings.filterButton),
        ),
      ),
    );
  }
}