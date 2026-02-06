import 'package:flutter/material.dart';
import 'package:flutter_notes_app/core/local_storage.dart';

import 'note_model.dart';

class NoteProvider extends ChangeNotifier {
  List<Note> notes = [];
  bool isLoading = true;

  NoteProvider() {
    loadNotes();
  }
  Future<void> loadNotes() async {
    notes = await LocalStorage.loadNotes();
    notifyListeners();
    isLoading = false;
  }

  void addNote(String title, String content) {
    notes.add(Note(
        id: DateTime.now().toString(),
        title: title,
        content: content,
        createdAt: DateTime.now()));
    LocalStorage.saveNotes(notes);
    notifyListeners();
  }

  void updateNote(Note note, String title, String content) {
    note.title = title;
    note.content = content;
    LocalStorage.saveNotes(notes);
    notifyListeners();
  }

  void deleteNote(Note note) {
    notes.remove(note);
    LocalStorage.saveNotes(notes);
    notifyListeners();
  }
}
