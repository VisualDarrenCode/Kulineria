import 'package:flutter/foundation.dart';

import '../data/local_storage_service.dart';
import '../models/note.dart';

/// Manages locally persisted personal culinary notes (CRUD).
class NotesProvider extends ChangeNotifier {
  NotesProvider(this._storage);

  final LocalStorageService _storage;
  List<Note> _notes = [];

  List<Note> get notes => List.unmodifiable(_notes);
  int get count => _notes.length;

  Future<void> init() async {
    _notes = await _storage.loadNotes();
    _sortByLatest();
    notifyListeners();
  }

  List<Note> notesFor(String culinaryId) {
    return _notes.where((note) => note.culinaryId == culinaryId).toList();
  }

  Future<void> addNote({
    required String culinaryId,
    required String text,
  }) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final now = DateTime.now();
    final note = Note(
      id: now.microsecondsSinceEpoch.toString(),
      culinaryId: culinaryId,
      text: trimmed,
      createdAt: now,
      updatedAt: now,
    );
    _notes.insert(0, note);
    notifyListeners();
    await _storage.saveNotes(_notes);
  }

  Future<void> updateNote({required String id, required String text}) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final index = _notes.indexWhere((n) => n.id == id);
    if (index < 0) return;

    _notes[index] = _notes[index].copyWith(
      text: trimmed,
      updatedAt: DateTime.now(),
    );
    _sortByLatest();
    notifyListeners();
    await _storage.saveNotes(_notes);
  }

  Future<void> deleteNote(String id) async {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
    await _storage.saveNotes(_notes);
  }

  void clear() {
    _notes = [];
    notifyListeners();
  }

  void _sortByLatest() {
    _notes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }
}
