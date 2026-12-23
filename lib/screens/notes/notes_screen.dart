import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/app_toast.dart';
import '../../models/culinary.dart';
import '../../models/note.dart';
import '../../providers/culinary_provider.dart';
import '../../providers/notes_provider.dart';
import '../../widgets/empty_state.dart';
import '../detail/detail_screen.dart';
import 'widgets/note_card.dart';

/// Notes screen ("Catatan") with full CRUD and dish linking.
class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final _inputController = TextEditingController();
  String? _selectedDishId;

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  Future<void> _addNote(List<Culinary> catalog) async {
    final text = _inputController.text.trim();
    if (text.isEmpty || catalog.isEmpty) return;

    final dishId = _selectedDishId ?? catalog.first.id;
    await context.read<NotesProvider>().addNote(culinaryId: dishId, text: text);
    if (!mounted) return;
    _inputController.clear();
    FocusScope.of(context).unfocus();
    showAppToast(context, AppStrings.noteAddedToast);
  }

  Future<void> _editNoteDialog(Note note) async {
    final editController = TextEditingController(text: note.text);
    final updatedText = await showDialog<String>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text(AppStrings.editNoteTitle),
          content: TextField(
            controller: editController,
            maxLines: 4,
            minLines: 2,
            autofocus: true,
            decoration: const InputDecoration(hintText: AppStrings.newNoteHint),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text(AppStrings.cancel),
            ),
            FilledButton(
              onPressed: () =>
                  Navigator.of(ctx).pop(editController.text.trim()),
              child: const Text(AppStrings.save),
            ),
          ],
        );
      },
    );
    editController.dispose();
    if (updatedText == null || updatedText.isEmpty || !mounted) return;

    await context.read<NotesProvider>().updateNote(
      id: note.id,
      text: updatedText,
    );
    if (!mounted) return;
    showAppToast(context, AppStrings.noteUpdatedToast);
  }

  Future<void> _deleteNoteDialog(Note note) async {
    final palette = AppColors.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text(AppStrings.deleteNoteTitle),
          content: const Text(AppStrings.deleteNoteConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text(AppStrings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: palette.danger,
                foregroundColor: palette.onDanger,
              ),
              child: const Text(AppStrings.delete),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted) return;

    await context.read<NotesProvider>().deleteNote(note.id);
    if (!mounted) return;
    showAppToast(context, AppStrings.noteDeletedToast);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final catalogProvider = context.watch<CulinaryProvider>();
    final catalog = catalogProvider.allItems;
    final notesProvider = context.watch<NotesProvider>();
    final notes = notesProvider.notes;

    final String? effectiveDishId = catalog.isEmpty
        ? null
        : (catalog.any((c) => c.id == _selectedDishId)
              ? _selectedDishId
              : catalog.first.id);

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppStrings.notesTitle, style: textTheme.headlineSmall),
                const SizedBox(height: 2),
                Text(
                  AppStrings.notesCount(notes.length),
                  style: textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Expanded(
            child: notes.isEmpty
                ? const EmptyState(
                    icon: Icons.edit_note_rounded,
                    title: AppStrings.notesEmptyTitle,
                    message: AppStrings.notesEmptyMessage,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
                    itemCount: notes.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final note = notes[index];
                      final dish = catalogProvider.findById(note.culinaryId);
                      return NoteCard(
                        key: ValueKey(note.id),
                        note: note,
                        dish: dish,
                        onOpenDish: dish == null
                            ? null
                            : () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        DetailScreen(culinaryId: dish.id),
                                  ),
                                );
                              },
                        onEdit: () => _editNoteDialog(note),
                        onDelete: () => _deleteNoteDialog(note),
                      );
                    },
                  ),
          ),
          if (catalog.isNotEmpty)
            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              decoration: BoxDecoration(
                color: palette.surface,
                border: Border(top: BorderSide(color: palette.line)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text(
                        '${AppStrings.selectDishLabel}:',
                        style: textTheme.labelMedium?.copyWith(
                          color: palette.muted,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: effectiveDishId,
                            isDense: true,
                            isExpanded: true,
                            dropdownColor: palette.surface,
                            style: textTheme.labelLarge,
                            items: catalog.map((dish) {
                              return DropdownMenuItem<String>(
                                value: dish.id,
                                child: Text(
                                  '${dish.name} (${dish.region})',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() => _selectedDishId = value);
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _inputController,
                          minLines: 1,
                          maxLines: 3,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _addNote(catalog),
                          decoration: const InputDecoration(
                            hintText: AppStrings.newNoteHint,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      FilledButton(
                        onPressed: () => _addNote(catalog),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(48, 48),
                          padding: EdgeInsets.zero,
                        ),
                        child: const Icon(Icons.send_rounded),
                      ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
