import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/notes/note_model.dart';

class LocalStorage {
  static const _notesKey = 'notes';

  static Future<void> saveNotes(List<Note> notes) async {
    final prefs = await SharedPreferences.getInstance();
    final data = notes.map((e) => (e).toJson()).toList();
    prefs.setString(_notesKey, jsonEncode(data));
  }

  static Future<List<Note>> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_notesKey);
    if (jsonString == null) return [];
    final List decoded = jsonDecode(jsonString);
    return decoded.map((e) => Note.fromJson(e)).toList();
  }
}
