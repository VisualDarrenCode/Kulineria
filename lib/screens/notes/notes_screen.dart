import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_toast.dart';
import '../../providers/culinary_provider.dart';
import '../../providers/notes_provider.dart';
import '../../widgets/empty_state.dart';
import 'widgets/note_card.dart';

/// [NotesScreen] menampilkan layar daftar catatan pribadi pengguna yang tersimpan lokal,
/// lengkap dengan form untuk menambahkan catatan baru berdasarkan pilihan kuliner.
class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final TextEditingController _textController = TextEditingController();
  String? _selectedCulinaryId;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  /// Menambahkan catatan baru melalui NotesProvider.
  void _addNote(BuildContext context) {
    final text = _textController.text.trim();
    if (text.isEmpty || _selectedCulinaryId == null) {
      showAppToast(context, 'Pilih kuliner dan tulis catatan terlebih dahulu.');
      return;
    }
    context.read<NotesProvider>().addNote(
          culinaryId: _selectedCulinaryId!,
          text: text,
        );
    _textController.clear();
    FocusScope.of(context).unfocus();
    showAppToast(context, AppStrings.noteAddedToast);
  }

  @override
  Widget build(BuildContext context) {
    final notesProvider = context.watch<NotesProvider>();
    final culinaryProvider = context.watch<CulinaryProvider>();
    final culinaries = culinaryProvider.allItems;

    // Set default selected culinary jika belum ada
    if (_selectedCulinaryId == null && culinaries.isNotEmpty) {
      _selectedCulinaryId = culinaries.first.id;
    }

    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.notesTitle,
                  style: textTheme.headlineMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  AppStrings.notesCount(notesProvider.count),
                  style: textTheme.bodySmall,
                ),
                const SizedBox(height: 16),
                // Card Form Tambah Catatan Baru
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: palette.surface,
                    borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                    border: Border.all(color: palette.line),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.selectDishLabel,
                        style: textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      // Dropdown pilihan kuliner
                      DropdownButtonFormField<String>(
                        initialValue: _selectedCulinaryId,
                        isExpanded: true,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: palette.bg,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(AppTheme.radiusSm),
                            borderSide: BorderSide(color: palette.line),
                          ),
                        ),
                        items: culinaries.map((culinary) {
                          return DropdownMenuItem<String>(
                            value: culinary.id,
                            child: Text(
                              culinary.name,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodyMedium,
                            ),
                          );
                        }).toList(),
                        onChanged: (val) {
                          setState(() {
                            _selectedCulinaryId = val;
                          });
                        },
                      ),
                      const SizedBox(height: 12),
                      // TextField isi catatan
                      TextField(
                        controller: _textController,
                        maxLines: 2,
                        decoration: InputDecoration(
                          hintText: AppStrings.newNoteHint,
                          filled: true,
                          fillColor: palette.bg,
                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(AppTheme.radiusSm),
                            borderSide: BorderSide(color: palette.line),
                          ),
                          contentPadding: const EdgeInsets.all(12),
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Tombol Simpan
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () => _addNote(context),
                          style: FilledButton.styleFrom(
                            backgroundColor: palette.alt,
                            foregroundColor: palette.onAlt,
                          ),
                          child: const Text('Simpan Catatan'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Daftar ListView catatan atau EmptyState jika kosong
          Expanded(
            child: notesProvider.notes.isEmpty
                ? const EmptyState(
                    icon: Icons.note_alt_outlined,
                    title: AppStrings.notesEmptyTitle,
                    message: AppStrings.notesEmptyMessage,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    itemCount: notesProvider.notes.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return NoteCard(note: notesProvider.notes[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
