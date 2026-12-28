import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/note.dart';

/// Reads and writes the notes as one JSON-encoded list on the device.
class NoteStorage {
  static const _key = 'notes';

  Future<List<Note>> load() async {
    final preferences = await SharedPreferences.getInstance();
    final json = preferences.getString(_key);
    if (json == null) return [];
    return [
      for (final item in jsonDecode(json) as List<dynamic>)
        Note.fromJson(item as Map<String, dynamic>),
    ];
  }

  Future<void> save(List<Note> notes) async {
    final preferences = await SharedPreferences.getInstance();
    final json = jsonEncode([for (final note in notes) note.toJson()]);
    final saved = await preferences.setString(_key, json);
    if (!saved) throw Exception('The device refused to save the notes');
  }
}
