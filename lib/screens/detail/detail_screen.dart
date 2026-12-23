import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_toast.dart';
import '../../models/culinary.dart';
import '../../providers/culinary_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/notes_provider.dart';
import '../../widgets/culinary_image.dart';
import '../../widgets/empty_state.dart';
import 'widgets/detail_info_card.dart';

/// Culinary detail screen showing description, ingredients, origin map link, and quick notes.
class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.culinaryId});

  final String culinaryId;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _openExternalMap(Culinary dish) async {
    final query = Uri.encodeComponent(
      '${dish.region}, ${dish.province}, Indonesia',
    );
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$query',
    );
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && mounted) {
        showAppToast(context, AppStrings.mapUnavailable);
      }
    } catch (_) {
      if (mounted) {
        showAppToast(context, AppStrings.mapUnavailable);
      }
    }
  }

  Future<void> _shareDish(Culinary dish) async {
    await SharePlus.instance.share(
      ShareParams(
        text: AppStrings.shareMessage(dish.name, dish.region, dish.province),
      ),
    );
  }

  Future<void> _submitQuickNote(String culinaryId) async {
    final text = _noteController.text.trim();
    if (text.isEmpty) return;
    await context.read<NotesProvider>().addNote(
      culinaryId: culinaryId,
      text: text,
    );
    if (!mounted) return;
    _noteController.clear();
    FocusScope.of(context).unfocus();
    showAppToast(context, AppStrings.noteAddedToast);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final dish = context.select<CulinaryProvider, Culinary?>(
      (c) => c.findById(widget.culinaryId),
    );

    if (dish == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyState(
          icon: Icons.restaurant_menu_rounded,
          title: AppStrings.searchEmptyTitle,
          message: AppStrings.catalogLoadError,
        ),
      );
    }

    final dishNotes = context.select<NotesProvider, List<dynamic>>(
      (n) => n.notesFor(dish.id),
    );
    final formattedReviews = NumberFormat.decimalPattern('id_ID')
        .format(dish.reviewCount);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: Color.alphaBlend(
                    palette.soft,
                    palette.surface,
                  ),
                ),
                icon: Icon(Icons.arrow_back_rounded, color: palette.text),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: Color.alphaBlend(
                      palette.soft,
                      palette.surface,
                    ),
                  ),
                  icon: Icon(Icons.share_outlined, color: palette.text),
                  onPressed: () => _shareDish(dish),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 12, 8),
                child: Selector<FavoritesProvider, bool>(
                  selector: (_, fav) => fav.isFavorite(dish.id),
                  builder: (context, isFav, _) {
                    return IconButton(
                      style: IconButton.styleFrom(
                        backgroundColor: Color.alphaBlend(
                          isFav ? palette.pill : palette.soft,
                          palette.surface,
                        ),
                      ),
                      icon: Icon(
                        isFav
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: isFav ? palette.onPill : palette.muted,
                      ),
                      onPressed: () async {
                        final added = await context
                            .read<FavoritesProvider>()
                            .toggleFavorite(dish.id);
                        if (!context.mounted) return;
                        showAppToast(
                          context,
                          added
                              ? AppStrings.favoriteAddedToast
                              : AppStrings.favoriteRemovedToast,
                        );
                      },
                    );
                  },
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: CulinaryImage(
                imagePath: dish.image,
                cacheWidth: 960,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: palette.alt,
                        borderRadius: BorderRadius.circular(
                          AppTheme.radiusPill,
                        ),
                      ),
                      child: Text(
                        dish.category,
                        style: textTheme.labelMedium?.copyWith(
                          color: palette.onAlt,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Icon(Icons.star_rounded, size: 20, color: palette.star),
                    const SizedBox(width: 4),
                    Text(
                      dish.rating.toStringAsFixed(1),
                      style: textTheme.titleSmall,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '($formattedReviews ${AppStrings.reviewCountText(dish.reviewCount).split(' ').last})',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(dish.name, style: textTheme.headlineMedium),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: palette.muted,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        '${dish.region}, ${dish.province} · ${dish.island}',
                        style: textTheme.bodyMedium?.copyWith(
                          color: palette.muted,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: dish.characteristics.map((tag) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: palette.soft,
                        borderRadius: BorderRadius.circular(
                          AppTheme.radiusPill,
                        ),
                      ),
                      child: Text(
                        tag,
                        style: textTheme.labelMedium?.copyWith(
                          color: palette.text,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 22),
                Text(AppStrings.descriptionTitle, style: textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(dish.description, style: textTheme.bodyLarge),
                const SizedBox(height: 22),
                Text(
                  AppStrings.mainIngredientsTitle,
                  style: textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                AppTheme.cardContainer(
                  context: context,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      children: dish.mainIngredients.map((ingredient) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.check_circle_rounded,
                                size: 18,
                                color: palette.alt,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  ingredient,
                                  style: textTheme.bodyMedium,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Text(AppStrings.infoTitle, style: textTheme.titleLarge),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: DetailInfoCard(
                        icon: Icons.category_outlined,
                        label: AppStrings.categoryLabel,
                        value: dish.category,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DetailInfoCard(
                        icon: Icons.public_rounded,
                        label: AppStrings.islandLabel,
                        value: dish.island,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                AppTheme.cardContainer(
                  context: context,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: palette.soft,
                            borderRadius: BorderRadius.circular(
                              AppTheme.radiusMd,
                            ),
                          ),
                          child: Icon(Icons.map_outlined, color: palette.hi),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppStrings.originTitle,
                                style: textTheme.bodySmall,
                              ),
                              Text(
                                '${dish.region}, ${dish.province}',
                                style: textTheme.titleSmall,
                              ),
                            ],
                          ),
                        ),
                        OutlinedButton(
                          onPressed: () => _openExternalMap(dish),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 38),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                          ),
                          child: const Text(AppStrings.openMap),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(AppStrings.quickNoteTitle, style: textTheme.titleLarge),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _noteController,
                        minLines: 1,
                        maxLines: 3,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => _submitQuickNote(dish.id),
                        decoration: const InputDecoration(
                          hintText: AppStrings.quickNoteHint,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    FilledButton(
                      onPressed: () => _submitQuickNote(dish.id),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(48, 48),
                        padding: EdgeInsets.zero,
                      ),
                      child: const Icon(Icons.send_rounded),
                    ),
                  ],
                ),
                if (dishNotes.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  ...dishNotes.map((note) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: AppTheme.cardContainer(
                        context: context,
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(note.text, style: textTheme.bodyMedium),
                              const SizedBox(height: 6),
                              Text(
                                DateFormat('d MMM yyyy, HH:mm')
                                    .format(note.updatedAt),
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
