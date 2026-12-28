import 'package:app4_notes_app/controllers/notes_controller.dart';
import 'package:app4_notes_app/models/note.dart';
import 'package:app4_notes_app/services/note_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /// A fresh controller reading the same storage, like an app restart.
  Future<NotesController> openApp() async {
    SharedPreferences.resetStatic();
    final controller = NotesController(NoteStorage());
    await controller.load();
    return controller;
  }

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('Note survives a JSON round trip', () {
    final note = Note(
      id: '1',
      title: 'Title',
      body: 'Body',
      createdAt: DateTime(2026, 12, 1, 9, 30),
      updatedAt: DateTime(2026, 12, 2, 10),
      isPinned: true,
    );
    expect(Note.fromJson(note.toJson()).toJson(), note.toJson());
  });

  test('create, edit, tick, pin and delete all survive a restart', () async {
    var app = await openApp();
    await app.create(title: 'Read chapter 4', body: 'State management');
    await app.create(title: 'Buy data', body: '');

    app = await openApp();
    expect(app.visibleNotes, hasLength(2));

    Note chapter() => app.visibleNotes.firstWhere((n) => n.body.isNotEmpty);
    await app.edit(chapter(), title: 'Read chapter 5', body: 'Navigation');
    await app.toggleDone(chapter());
    await app.togglePinned(chapter());

    app = await openApp();
    expect(app.visibleNotes.first.title, 'Read chapter 5');
    expect(app.visibleNotes.first.isDone, isTrue);
    expect(app.visibleNotes.first.isPinned, isTrue);

    await app.delete(app.visibleNotes.first);
    app = await openApp();
    expect(app.visibleNotes.single.title, 'Buy data');
  });

  test('search looks at the title and the body, ignoring case', () async {
    final app = await openApp();
    await app.create(title: 'Groceries', body: 'Rice and beans');
    await app.create(title: 'Assignment', body: 'Flutter apps');

    app.search('RICE');
    expect(app.visibleNotes.single.title, 'Groceries');
    app.search('assign');
    expect(app.visibleNotes.single.title, 'Assignment');
    app.search('zzz');
    expect(app.visibleNotes, isEmpty);
  });

  test('unreadable saved data is reported and left alone', () async {
    SharedPreferences.setMockInitialValues({'notes': 'not json'});
    final app = await openApp();
    expect(app.status, LoadStatus.failed);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('notes'), 'not json');
  });
}
