import 'package:flutter/foundation.dart';

import '../models/note.dart';
import '../services/note_storage.dart';

enum LoadStatus { loading, ready, failed }

/// Holds the notes in memory and saves every change to [NoteStorage].
class NotesController extends ChangeNotifier {
  NotesController(this._storage);

  final NoteStorage _storage;

  List<Note> _notes = [];
  String _query = '';
  LoadStatus _status = LoadStatus.loading;

  LoadStatus get status => _status;
  String get query => _query;
  bool get hasNotes => _notes.isNotEmpty;

  /// Notes matching the search: pinned first, then most recently edited.
  List<Note> get visibleNotes =>
      _notes.where((note) => note.matches(_query)).toList()..sort((a, b) {
        if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
        return b.updatedAt.compareTo(a.updatedAt);
      });

  Future<void> load() async {
    _status = LoadStatus.loading;
    notifyListeners();
    try {
      _notes = await _storage.load();
      _status = LoadStatus.ready;
    } catch (error) {
      // Stay in the failed state so unreadable data is never overwritten.
      debugPrint('Could not load notes: $error');
      _status = LoadStatus.failed;
    }
    notifyListeners();
  }

  void search(String query) {
    _query = query;
    notifyListeners();
  }

  Future<void> create({required String title, required String body}) {
    final now = DateTime.now();
    final note = Note(
      id: now.microsecondsSinceEpoch.toString(),
      title: title,
      body: body,
      createdAt: now,
      updatedAt: now,
    );
    return _commit([..._notes, note]);
  }

  Future<void> edit(Note note, {required String title, required String body}) =>
      _replace(
        note.copyWith(title: title, body: body, updatedAt: DateTime.now()),
      );

  Future<void> togglePinned(Note note) =>
      _replace(note.copyWith(isPinned: !note.isPinned));

  Future<void> toggleDone(Note note) =>
      _replace(note.copyWith(isDone: !note.isDone));

  Future<void> delete(Note note) => _commit([
    for (final other in _notes)
      if (other.id != note.id) other,
  ]);

  /// Puts back a note removed by [delete].
  Future<void> restore(Note note) => _commit([..._notes, note]);

  Future<void> _replace(Note updated) => _commit([
    for (final note in _notes) note.id == updated.id ? updated : note,
  ]);

  Future<void> _commit(List<Note> notes) async {
    _notes = notes;
    notifyListeners();
    await _storage.save(notes);
  }
}
