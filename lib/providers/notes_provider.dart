import 'package:flutter/foundation.dart';

import '../data/local_storage_service.dart';
import '../models/note.dart';

/// [NotesProvider] bertanggung jawab mengelola state catatan pribadi kuliner (CRUD)
/// dan melakukan persistensi data secara lokal menggunakan [LocalStorageService].
class NotesProvider extends ChangeNotifier {
  NotesProvider(this._storage);

  final LocalStorageService _storage;
  List<Note> _notes = [];

  /// Mengembalikan daftar catatan yang tidak dapat diubah (read-only).
  List<Note> get notes => List.unmodifiable(_notes);

  /// Mengembalikan jumlah total catatan pribadi yang tersimpan.
  int get count => _notes.length;

  /// Inisialisasi awal: memuat catatan dari penyimpanan lokal dan mengurutkannya.
  Future<void> init() async {
    _notes = await _storage.loadNotes();
    _sortByLatest();
    notifyListeners();
  }

  /// Mengembalikan daftar catatan yang spesifik untuk kuliner tertentu ([culinaryId]).
  List<Note> notesFor(String culinaryId) {
    return _notes.where((note) => note.culinaryId == culinaryId).toList();
  }

  /// Menambahkan catatan pribadi baru untuk kuliner tertentu.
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
    // Masukkan ke posisi paling atas agar langsung terlihat
    _notes.insert(0, note);
    notifyListeners();
    await _storage.saveNotes(_notes);
  }

  /// Memperbarui isi teks catatan yang sudah ada berdasarkan [id].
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

  /// Menghapus catatan berdasarkan [id] uniknya.
  Future<void> deleteNote(String id) async {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
    await _storage.saveNotes(_notes);
  }

  /// Membersihkan seluruh daftar catatan.
  void clear() {
    _notes = [];
    notifyListeners();
  }

  /// Mengurutkan catatan berdasarkan waktu pembaruan terbaru (terbaru di atas).
  void _sortByLatest() {
    _notes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }
}
