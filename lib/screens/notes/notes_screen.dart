import 'package:flutter/material.dart';

import '../../core/constants/strings.dart';
import '../../widgets/empty_state.dart';

/// STUB: akan ditimpa Orang 5.
class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: EmptyState(
        icon: Icons.edit_note_rounded,
        title: AppStrings.notesEmptyTitle,
        message: AppStrings.notesEmptyMessage,
      ),
    );
  }
}