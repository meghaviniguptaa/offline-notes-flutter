import 'package:hive/hive.dart';
import '../models/note.dart';

class LocalDB {
  static const String boxName = 'notes';

  static Future<void> init() async {
    await Hive.openBox(boxName);
  }

  static Box get box => Hive.box(boxName);

  static void saveNote(Note note) {
    box.put(note.id, note.toMap());
  }

  static void deleteNote(String id) {
    box.delete(id);
  }

  static List<Map> getNotes() {
    return box.values.cast<Map>().toList();
  }
}
