import 'package:material_ui/material_ui.dart';

import '../controllers/notes_controller.dart';
import '../models/note.dart';
import '../widgets/message_view.dart';
import '../widgets/note_card.dart';
import 'note_editor_screen.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key, required this.controller});

  final NotesController controller;

  Future<void> _openEditor(BuildContext context, [Note? note]) async {
    final draft = await Navigator.push<NoteDraft>(
      context,
      MaterialPageRoute(builder: (_) => NoteEditorScreen(note: note)),
    );
    if (draft == null || !context.mounted) return;
    await _save(
      context,
      note == null
          ? controller.create(title: draft.title, body: draft.body)
          : controller.edit(note, title: draft.title, body: draft.body),
    );
  }

  Future<void> _delete(BuildContext context, Note note) async {
    final messenger = ScaffoldMessenger.of(context);
    await _save(context, controller.delete(note));
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Deleted "${note.title}"'),
          persist: false,
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => controller.restore(note),
          ),
        ),
      );
  }

  /// Waits for a change to reach storage and tells the user if it did not.
  Future<void> _save(BuildContext context, Future<void> change) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await change;
    } catch (error) {
      debugPrint('Could not save notes: $error');
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not save. Please try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => Scaffold(
        appBar: AppBar(title: const Text('Notes')),
        floatingActionButton: controller.status == LoadStatus.ready
            ? FloatingActionButton.extended(
                onPressed: () => _openEditor(context),
                icon: const Icon(Icons.add),
                label: const Text('New note'),
              )
            : null,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: switch (controller.status) {
                LoadStatus.loading => const CircularProgressIndicator(),
                LoadStatus.failed => MessageView(
                  icon: Icons.error_outline,
                  title: 'Your notes could not be opened',
                  message: 'Nothing has been deleted.',
                  action: FilledButton(
                    onPressed: controller.load,
                    child: const Text('Try again'),
                  ),
                ),
                LoadStatus.ready => _buildNotes(context),
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNotes(BuildContext context) {
    final notes = controller.visibleNotes;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: SearchBar(
            hintText: 'Search notes',
            elevation: const WidgetStatePropertyAll(0),
            leading: const Padding(
              padding: EdgeInsets.only(left: 8),
              child: Icon(Icons.search),
            ),
            onChanged: controller.search,
          ),
        ),
        Expanded(
          child: notes.isEmpty
              ? _buildEmptyMessage()
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                  itemCount: notes.length,
                  itemBuilder: (context, index) {
                    final note = notes[index];
                    return NoteCard(
                      key: ValueKey(note.id),
                      note: note,
                      onTap: () => _openEditor(context, note),
                      onToggleDone: () =>
                          _save(context, controller.toggleDone(note)),
                      onTogglePinned: () =>
                          _save(context, controller.togglePinned(note)),
                      onDelete: () => _delete(context, note),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyMessage() => controller.hasNotes
      ? MessageView(
          icon: Icons.search_off,
          title: 'No notes found',
          message: 'Nothing matches "${controller.query.trim()}".',
        )
      : const MessageView(
          icon: Icons.note_alt_outlined,
          title: 'No notes yet',
          message: 'Notes you add are saved on this device.',
        );
}
