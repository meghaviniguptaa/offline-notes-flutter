import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/note.dart';
import '../services/local_db.dart';
import '../services/sync_service.dart';

class NotesScreen extends StatefulWidget {
  @override
  _NotesScreenState createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();

  void addNote() {
    final note = Note(
      id: Uuid().v4(),
      title: titleController.text,
      content: contentController.text,
    );
    LocalDB.saveNote(note);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final notes = LocalDB.getNotes();

    return Scaffold(
      appBar: AppBar(
        title: Text('Offline Notes'),
        actions: [
          IconButton(
            icon: Icon(Icons.sync),
            onPressed: () async {
              await SyncService.syncNotes();
            },
          )
        ],
      ),
      body: ListView(
        children: notes.map((note) {
          return ListTile(
            title: Text(note['title']),
            subtitle: Text(note['content']),
            trailing: IconButton(
              icon: Icon(Icons.delete),
              onPressed: () {
                LocalDB.deleteNote(note['id']);
                setState(() {});
              },
            ),
          );
        }).toList(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addNote,
        child: Icon(Icons.add),
      ),
    );
  }
}
