import 'package:flutter/material.dart';
import '../models/note.dart';
import '../services/hive_service.dart';

class NoteProvider extends ChangeNotifier {
  List<Note> _notes = [];
  String _searchQuery = '';

  List<Note> get notes {
    if (_searchQuery.isEmpty) {
      return _notes;
    }
    return _notes
        .where((note) =>
            note.title.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  NoteProvider() {
    loadNotes();
  }

  void loadNotes() {
    final box = HiveService.getBox();
    _notes = box.values.toList();
    notifyListeners();
  }

  Future<void> addNote(String title, String description) async {
    final box = HiveService.getBox();
    final note = Note(title: title, description: description);
    await box.add(note);
    loadNotes();
  }

  Future<void> updateNote(Note note, String title, String description) async {
    note.title = title;
    note.description = description;
    await note.save();
    loadNotes();
  }

  Future<void> deleteNote(Note note) async {
    await note.delete();
    loadNotes();
  }

  void searchNotes(String query) {
    _searchQuery = query;
    notifyListeners();
  }
}
