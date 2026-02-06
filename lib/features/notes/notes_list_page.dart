import 'package:flutter/material.dart';
import 'package:flutter_notes_app/features/notes/note_edit_page.dart';
import 'package:flutter_notes_app/features/notes/note_provider.dart';
import 'package:provider/provider.dart';

class NotesListPage extends StatelessWidget {
  const NotesListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NoteProvider>();
    if (provider.isLoading) {
      return const Scaffold(
        body: CircularProgressIndicator(),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text("Notes App"), centerTitle: true),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => const NoteEditPage()));
          },
          child: const Icon(Icons.edit)),
      body: provider.notes.isEmpty
      ? const Center(child: Text("No Notes Found"),)
      : ListView.builder(
          itemCount: provider.notes.length,
          itemBuilder: (context, index){
            final note = provider.notes[index];
            return ListTile(
              title: Text(note.title),
              subtitle: Text(note.content, maxLines: 1),
              onTap: (){
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context)=> NoteEditPage(note: note)));
              },
              trailing: IconButton(
                  onPressed: (){
                    context.read<NoteProvider>().deleteNote(note);
                  }, icon: const Icon(Icons.delete)),
            );
          })
    );
  }
}
