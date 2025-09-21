// lib/controllers/notes_controller.dart

import 'package:get/get.dart';
import 'package:new_notes/data/models/note_model.dart';
import 'package:new_notes/db/db_helper.dart';

class NotesController extends GetxController {
  var notes = <Note>[].obs;
  var filteredNotes = <Note>[].obs;

  @override
  void onInit() {
    super.onInit();
    getNotes();
  }

  Future<void> getNotes() async {
    List<Map<String, dynamic>> noteMaps = await DBHelper.query();
    notes.assignAll(noteMaps.map((e) => Note.fromMap(e)).toList());
    filteredNotes.assignAll(notes);
  }

  Future<void> addNote(Note note) async {
    await DBHelper.insert(note);
    getNotes();
  }

  Future<void> deleteNote(int id) async {
    await DBHelper.delete(id);
    getNotes();
  }

  Future<void> updateNote(Note note) async {
    await DBHelper.update(note);
    getNotes();
  }

  void filterNotes(String query) {
    if (query.isEmpty) {
      filteredNotes.assignAll(notes);
    } else {
      filteredNotes.assignAll(
          notes.where((note) =>
          note.title.toLowerCase().contains(query.toLowerCase()) ||
              note.content.toLowerCase().contains(query.toLowerCase())
          ).toList()
      );
    }
  }
}