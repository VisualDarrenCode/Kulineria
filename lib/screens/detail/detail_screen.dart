import 'package:material_ui/material_ui.dart';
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
import 'widgets/detail_info_card.dart';

/// [DetailScreen] menampilkan informasi lengkap suatu hidangan kuliner,
/// tombol aksi (Favorit, Bagikan, Buka Peta), deskripsi, bahan utama, serta catatan pribadi.
class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.culinaryId});

  final String culinaryId;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final TextEditingController _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  /// Membuka aplikasi peta eksternal (Google Maps) untuk mencari lokasi asal kuliner.
  Future<void> _openMap(Culinary culinary) async {
    final query = Uri.encodeComponent(
        '${culinary.name} ${culinary.region}, ${culinary.province}');
    final url =
        Uri.parse('https://www.google.com/maps/search/?api=1&query=$query');
    try {
      final bool launched =
          await launchUrl(url, mode: LaunchMode.externalApplication);
      if (!mounted) return;
      if (!launched) {
        showAppToast(context, AppStrings.mapUnavailable);
      }
    } catch (_) {
      if (!mounted) return;
      showAppToast(context, AppStrings.mapUnavailable);
    }
  }

  /// Membagikan informasi kuliner ke aplikasi lain menggunakan share_plus.
  void _shareCulinary(Culinary culinary) {
    Share.share(AppStrings.shareMessage(
        culinary.name, culinary.region, culinary.province));
  }

  /// Menambahkan catatan cepat langsung dari halaman detail.
  void _addQuickNote(String culinaryId) {
    final text = _noteController.text.trim();
    if (text.isEmpty) return;
    context.read<NotesProvider>().addNote(culinaryId: culinaryId, text: text);
    _noteController.clear();
    FocusScope.of(context).unfocus();
    showAppToast(context, AppStrings.noteAddedToast);
  }

  @override
  Widget build(BuildContext context) {
    final culinaryProvider = context.watch<CulinaryProvider>();
    final culinary = culinaryProvider.allItems.firstWhere(
      (item) => item.id == widget.culinaryId,
      orElse: () => Culinary(
        id: widget.culinaryId,
        name: widget.culinaryId,
        image: '',
        region: '',
        province: '',
        island: '',
        category: '',
        description: '',
        mainIngredients: [],
        characteristics: [],
        rating: 0.0,
        reviewCount: 0,
        isFeatured: false,
      ),
    );

    if (culinary.name.isEmpty) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text(AppStrings.catalogLoadError)),
      );
    }

    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // SliverAppBar dengan gambar hero dan tombol aksi (Share & Favorite)
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  CulinaryImage(imagePath: culinary.image, cacheWidth: 960),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.4),
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.6),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.share_outlined),
                color: Colors.white,
                onPressed: () => _shareCulinary(culinary),
              ),
              Selector<FavoritesProvider, bool>(
                selector: (_, fav) => fav.isFavorite(culinary.id),
                builder: (context, isFavorite, _) {
                  return IconButton(
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? palette.alt : Colors.white,
                    ),
                    onPressed: () async {
                      final added = context
                          .read<FavoritesProvider>()
                          .toggleFavorite(culinary.id);
                      final isAdded = await added;
                      if (!context.mounted) return;
                      showAppToast(
                        context,
                        isAdded
                            ? AppStrings.favoriteAddedToast
                            : AppStrings.favoriteRemovedToast,
                      );
                    },
                  );
                },
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badge Kategori & Rating
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: palette.soft,
                          borderRadius:
                              BorderRadius.circular(AppTheme.radiusPill),
                        ),
                        child: Text(
                          culinary.category,
                          style: textTheme.labelMedium?.copyWith(
                            color: palette.alt,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.star,
                          size: 18, color: AppColors.starGold),
                      const SizedBox(width: 4),
                      Text(
                        culinary.rating.toStringAsFixed(1),
                        style: textTheme.titleSmall,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '(${culinary.reviewCount})',
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    culinary.name,
                    style: textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined,
                          size: 16, color: palette.muted),
                      const SizedBox(width: 4),
                      Text(
                        culinary.fullOrigin,
                        style: textTheme.bodyMedium
                            ?.copyWith(color: palette.muted),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Tombol Buka Peta Google Maps
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => _openMap(culinary),
                      icon: const Icon(Icons.map_outlined),
                      label: const Text(AppStrings.openMap),
                      style: FilledButton.styleFrom(
                        backgroundColor: palette.hi,
                        foregroundColor: palette.onHi,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppTheme.radiusMd),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Bagian Deskripsi
                  Text(
                    AppStrings.descriptionTitle,
                    style: textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    culinary.description,
                    style: textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 24),
                  // Bagian Bahan Utama
                  Text(
                    AppStrings.mainIngredientsTitle,
                    style: textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  ...culinary.mainIngredients.map(
                    (ingredient) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: palette.alt,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              ingredient,
                              style: textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Kartu Info Tambahan
                  DetailInfoCard(culinary: culinary),
                  const SizedBox(height: 32),
                  // Bagian Input Catatan Pribadi Cepat
                  Text(
                    AppStrings.quickNoteTitle,
                    style: textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _noteController,
                          decoration: InputDecoration(
                            hintText: AppStrings.quickNoteHint,
                            filled: true,
                            fillColor: palette.surface,
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.circular(AppTheme.radiusMd),
                              borderSide: BorderSide(color: palette.line),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.circular(AppTheme.radiusMd),
                              borderSide: BorderSide(color: palette.line),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      IconButton.filled(
                        onPressed: () => _addQuickNote(culinary.id),
                        icon: const Icon(Icons.send_rounded),
                        style: IconButton.styleFrom(
                          backgroundColor: palette.alt,
                          foregroundColor: palette.onAlt,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(AppTheme.radiusMd),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Daftar catatan yang terhubung dengan kuliner ini
                  Consumer<NotesProvider>(
                    builder: (context, notesProvider, _) {
                      final notes = notesProvider.notesFor(culinary.id);
                      if (notes.isEmpty) {
                        return const SizedBox.shrink();
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: notes.map((note) {
                          return Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: palette.surface,
                              borderRadius:
                                  BorderRadius.circular(AppTheme.radiusSm),
                              border: Border.all(color: palette.line),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    note.text,
                                    style: textTheme.bodyMedium,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline,
                                      size: 18),
                                  color: palette.muted,
                                  onPressed: () {
                                    notesProvider.deleteNote(note.id);
                                    showAppToast(
                                        context, AppStrings.noteDeletedToast);
                                  },
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
