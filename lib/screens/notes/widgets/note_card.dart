import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/app_toast.dart';
import '../../../models/culinary.dart';
import '../../../models/note.dart';
import '../../../providers/culinary_provider.dart';
import '../../../providers/notes_provider.dart';
import '../../detail/detail_screen.dart';
import '../../../widgets/culinary_image.dart';

/// [NoteCard] menampilkan kartu individual untuk setiap catatan pribadi,
/// termasuk foto kuliner, nama, tanggal pembaruan, serta tombol aksi Edit dan Hapus.
class NoteCard extends StatelessWidget {
  const NoteCard({super.key, required this.note});

  final Note note;

  /// Navigasi ke halaman detail kuliner saat nama kuliner ditekan.
  void _navigateToDetail(BuildContext context, String culinaryId) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DetailScreen(culinaryId: culinaryId),
      ),
    );
  }

  /// Menampilkan dialog untuk mengedit isi catatan.
  void _showEditDialog(BuildContext context) {
    final controller = TextEditingController(text: note.text);
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(AppStrings.editNoteTitle),
          content: TextField(
            controller: controller,
            maxLines: 3,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text(AppStrings.cancel),
            ),
            FilledButton(
              onPressed: () {
                final text = controller.text.trim();
                if (text.isNotEmpty) {
                  context
                      .read<NotesProvider>()
                      .updateNote(id: note.id, text: text);
                  showAppToast(context, AppStrings.noteUpdatedToast);
                }
                Navigator.of(dialogContext).pop();
              },
              child: const Text(AppStrings.save),
            ),
          ],
        );
      },
    );
  }

  /// Menampilkan dialog konfirmasi penghapusan catatan.
  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(AppStrings.deleteNoteTitle),
          content: const Text(AppStrings.deleteNoteConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text(AppStrings.cancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                  backgroundColor: AppColors.dangerLight),
              onPressed: () {
                context.read<NotesProvider>().deleteNote(note.id);
                showAppToast(context, AppStrings.noteDeletedToast);
                Navigator.of(dialogContext).pop();
              },
              child: const Text(AppStrings.delete),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final culinaryProvider = context.watch<CulinaryProvider>();
    final culinary = culinaryProvider.allItems.firstWhere(
      (item) => item.id == note.culinaryId,
      orElse: () => Culinary(
        id: note.culinaryId,
        name: note.culinaryId,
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

    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return AppTheme.cardContainer(
      context: context,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Thumbnail foto kuliner
                if (culinary.image.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                    child: SizedBox(
                      width: 48,
                      height: 48,
                      child: CulinaryImage(
                          imagePath: culinary.image, cacheWidth: 120),
                    ),
                  ),
                if (culinary.image.isNotEmpty) const SizedBox(width: 12),
                // Nama kuliner & tanggal
                Expanded(
                  child: InkWell(
                    onTap: () => _navigateToDetail(context, note.culinaryId),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          culinary.name,
                          style: textTheme.titleMedium?.copyWith(
                            color: palette.alt,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${culinary.region} · ${_formatDate(note.updatedAt)}',
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
                // Tombol Edit
                IconButton(
                  icon: const Icon(Icons.edit_outlined, size: 20),
                  color: palette.muted,
                  onPressed: () => _showEditDialog(context),
                ),
                // Tombol Hapus
                IconButton(
                  icon: const Icon(Icons.delete_outline, size: 20),
                  color: palette.muted,
                  onPressed: () => _showDeleteDialog(context),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Teks catatan
            Text(
              note.text,
              style: textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  /// Format tanggal & waktu ke string baca (dd/MM/yyyy HH:mm).
  String _formatDate(DateTime dt) {
    return '${dt.day}/${dt.month}/${dt.year} ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }
}
