import 'package:hive_ce_flutter/hive_flutter.dart';
import '../models/note.dart';

class HiveService {
  static const String boxName = 'notesBox';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(NoteAdapter());
    await Hive.openBox<Note>(boxName);
  }

  static Box<Note> getBox() {
    return Hive.box<Note>(boxName);
  }
}
