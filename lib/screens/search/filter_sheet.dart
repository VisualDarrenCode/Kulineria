import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/culinary_provider.dart';
import '../../widgets/category_chip.dart';

/// Modal bottom sheet allowing combined Category and Island/Region filtering.
class FilterSheet extends StatefulWidget {
  const FilterSheet({super.key});

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  late String _category;
  late String _island;

  @override
  void initState() {
    super.initState();
    final provider = context.read<CulinaryProvider>();
    _category = provider.selectedCategory;
    _island = provider.selectedIsland;
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final provider = context.watch<CulinaryProvider>();
    final int matchCount = provider.countMatchesForFilter(
      category: _category,
      island: _island,
    );

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: palette.line,
                    borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppStrings.filterSheetTitle,
                    style: textTheme.titleLarge,
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                AppStrings.categoryHeading,
                style: textTheme.labelMedium?.copyWith(
                  color: palette.muted,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: AppStrings.categories.map((cat) {
                  return CategoryChip(
                    label: cat,
                    selected: _category == cat,
                    onTap: () => setState(() => _category = cat),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              Text(
                AppStrings.regionHeading,
                style: textTheme.labelMedium?.copyWith(
                  color: palette.muted,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: AppStrings.islands.map((island) {
                  return CategoryChip(
                    label: island,
                    selected: _island == island,
                    onTap: () => setState(() => _island = island),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: palette.soft,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.restaurant_menu_rounded,
                      size: 18,
                      color: palette.hi,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        AppStrings.filterMatchCount(matchCount),
                        style: textTheme.bodySmall?.copyWith(
                          color: palette.text,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _category = AppStrings.all;
                          _island = AppStrings.all;
                        });
                      },
                      child: const Text(AppStrings.resetFilter),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      onPressed: () {
                        provider.applyFilters(
                          category: _category,
                          island: _island,
                        );
                        Navigator.of(context).pop(true);
                      },
                      child: const Text(AppStrings.applyFilter),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
