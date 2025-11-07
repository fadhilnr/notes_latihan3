// presentation/providers/note_provider.dart
// State Management dengan Riverpod

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/note_repository_impl.dart';
import '../../../domain/entities/note.dart';
import '../../../domain/repositories/note_repository.dart';


// Provider untuk Repository (Global)
final noteRepositoryProvider = Provider<NoteRepository>((ref) {
  return NoteRepositoryImpl();
});

// Provider untuk daftar notes (Global State)
final notesProvider = StateNotifierProvider<NotesNotifier, List<Note>>((ref) {
  final repository = ref.watch(noteRepositoryProvider);
  return NotesNotifier(repository);
});

// Provider untuk search query
final searchQueryProvider = StateProvider<String>((ref) => '');

// Provider untuk filtered notes (berdasarkan search)
final filteredNotesProvider = Provider<List<Note>>((ref) {
  final notes = ref.watch(notesProvider);
  final query = ref.watch(searchQueryProvider);
  
  if (query.isEmpty) {
    return notes;
  }
  
  final lowerQuery = query.toLowerCase();
  return notes.where((note) {
    return note.title.toLowerCase().contains(lowerQuery) ||
           note.content.toLowerCase().contains(lowerQuery);
  }).toList();
});

// StateNotifier untuk manage note operations
class NotesNotifier extends StateNotifier<List<Note>> {
  final NoteRepository _repository;

  NotesNotifier(this._repository) : super([]) {
    // Load notes saat pertama kali
    loadNotes();
  }

  void loadNotes() {
    state = _repository.getAllNotes();
  }

  void addNote(Note note) {
    _repository.addNote(note);
    loadNotes(); // Refresh state
  }

  void updateNote(Note note) {
    _repository.updateNote(note);
    loadNotes(); // Refresh state
  }

  void deleteNote(String id) {
    _repository.deleteNote(id);
    loadNotes(); // Refresh state
  }

  Note? getNoteById(String id) {
    return _repository.getNoteById(id);
  }
}