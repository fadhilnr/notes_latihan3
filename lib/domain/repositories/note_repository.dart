// domain/repositories/note_repository.dart
// Repository Abstract - kontrak/interface untuk data layer

import '../entities/note.dart';

abstract class NoteRepository {
  // Get all notes
  List<Note> getAllNotes();
  
  // Get single note by id
  Note? getNoteById(String id);
  
  // Add new note
  void addNote(Note note);
  
  // Update existing note
  void updateNote(Note note);
  
  // Delete note
  void deleteNote(String id);
  
  // Search notes
  List<Note> searchNotes(String query);
}