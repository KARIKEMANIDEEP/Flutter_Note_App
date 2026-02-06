import 'package:flutter/material.dart';
import 'package:flutter_notes_app/app.dart';
import 'package:flutter_notes_app/features/notes/note_provider.dart';
import 'package:provider/provider.dart';
void main(){
  runApp(ChangeNotifierProvider(create: (_)=> NoteProvider(),
    child: const MyApp(),));
}