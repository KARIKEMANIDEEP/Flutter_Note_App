import 'package:flutter/material.dart';
import 'package:flutter_notes_app/features/notes/notes_list_page.dart';
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NotesListPage(),
    );
  }
}
