import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../models/culinary.dart';
import '../../../models/note.dart';
import '../../../widgets/culinary_image.dart';

/// Card displaying a single personal note with linked dish thumbnail and edit/delete actions.
class NoteCard extends StatelessWidget {
  const NoteCard({
    super.key,
    required this.note,
    required this.dish,
    required this.onOpenDish,
    required this.onEdit,
    required this.onDelete,
  });

  final Note note;
  final Culinary? dish;
  final VoidCallback? onOpenDish;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final dateText = DateFormat('d MMM yyyy, HH:mm').format(note.updatedAt);

    return AppTheme.cardContainer(
      context: context,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(note.text, style: textTheme.bodyLarge),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: onOpenDish,
                    borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                    child: Row(
                      children: [
                        if (dish != null)
                          CulinaryImage(
                            imagePath: dish!.image,
                            width: 36,
                            height: 36,
                            borderRadius: BorderRadius.circular(
                              AppTheme.radiusSm,
                            ),
                            iconSize: 18,
                          )
                        else
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: palette.soft,
                              borderRadius: BorderRadius.circular(
                                AppTheme.radiusSm,
                              ),
                            ),
                            child: Icon(
                              Icons.restaurant_rounded,
                              size: 18,
                              color: palette.hi,
                            ),
                          ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                dish?.name ?? note.culinaryId,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.titleSmall,
                              ),
                              Text(dateText, style: textTheme.bodySmall),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                IconButton(
                  onPressed: onEdit,
                  icon: Icon(Icons.edit_outlined, size: 20, color: palette.hi),
                  tooltip: 'Edit',
                ),
                IconButton(
                  onPressed: onDelete,
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    size: 20,
                    color: palette.danger,
                  ),
                  tooltip: 'Hapus',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
