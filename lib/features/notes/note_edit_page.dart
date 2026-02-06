import 'package:flutter/material.dart';
import 'package:flutter_notes_app/features/notes/note_provider.dart';
import 'package:provider/provider.dart';

import 'note_model.dart';

class NoteEditPage extends StatelessWidget {
  final Note? note;
  const NoteEditPage({super.key, this.note});

  @override
  Widget build(BuildContext context) {
    final titleController = TextEditingController(text: note?.title = '');
    final contentController = TextEditingController(text: note?.content = '');

    return Scaffold(
      appBar: AppBar(
          title: Text(note == null ? "Add Note" : "Edit Note"),
          centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: contentController,
              decoration: const InputDecoration(labelText: "Content"),
            ),
            const SizedBox(height: 6),
            ElevatedButton(
                onPressed: () {
                  if (note == null) {
                    context
                        .read<NoteProvider>()
                        .addNote(titleController.text, contentController.text);
                  } else {
                    context.read<NoteProvider>().updateNote(
                        note!, titleController.text, contentController.text);
                  }
                  Navigator.pop(context);

                },
                child: const Text("Save")),

          ],
        ),
      ),
    );
  }
}
