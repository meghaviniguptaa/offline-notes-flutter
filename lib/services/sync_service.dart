import 'package:cloud_firestore/cloud_firestore.dart';
import 'local_db.dart';

class SyncService {
  static Future<void> syncNotes() async {
    final notes = LocalDB.getNotes();

    for (var note in notes) {
      if (note['isSynced'] == false) {
        await FirebaseFirestore.instance
            .collection('notes')
            .doc(note['id'])
            .set(note);

        note['isSynced'] = true;
        LocalDB.box.put(note['id'], note);
      }
    }
  }
}
