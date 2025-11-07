// data/repositories/note_repository_impl.dart
// Implementasi konkret dari NoteRepository

import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';

class NoteRepositoryImpl implements NoteRepository {
  // Simulasi database dengan List (In-Memory Storage)
  // Dalam produksi, ini bisa diganti dengan SQLite, Hive, dll
  final List<Note> _notes = [];

  @override
  List<Note> getAllNotes() {
    // Return sorted by updatedAt (terbaru di atas)
    final sortedNotes = List<Note>.from(_notes);
    sortedNotes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return sortedNotes;
  }

  @override
  Note? getNoteById(String id) {
    try {
      return _notes.firstWhere((note) => note.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  void addNote(Note note) {
    _notes.add(note);
  }

  @override
  void updateNote(Note note) {
    final index = _notes.indexWhere((n) => n.id == note.id);
    if (index != -1) {
      _notes[index] = note;
    }
  }

  @override
  void deleteNote(String id) {
    _notes.removeWhere((note) => note.id == id);
  }

  @override
  List<Note> searchNotes(String query) {
    if (query.isEmpty) {
      return getAllNotes();
    }
    
    final lowerQuery = query.toLowerCase();
    return _notes.where((note) {
      return note.title.toLowerCase().contains(lowerQuery) ||
             note.content.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}