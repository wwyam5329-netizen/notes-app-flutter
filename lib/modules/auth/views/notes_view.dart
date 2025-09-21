// lib/modules/auth/views/notes_view.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_notes/modules/home/controllers/notes_controller.dart';
import 'package:new_notes/data/models/note_model.dart';
import 'package:new_notes/modules/auth/widgets/custom_app_bar.dart';
import 'package:new_notes/modules/auth/widgets/custom_note_item.dart';
import 'package:new_notes/modules/auth/widgets/add_note_button.dart';


class NotesView extends StatelessWidget {
  const NotesView({super.key});

  @override
  Widget build(BuildContext context) {
    final NotesController notesController = Get.find<NotesController>();

    return Scaffold(
      appBar: CustomAppBar(
        title: 'ملاحظاتي',
        onSearchChanged: (query) {
          notesController.filterNotes(query);
        },
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (notesController.filteredNotes.isEmpty) {
                return const Center(
                  child: Text(
                    'لا توجد ملاحظات. اضغط على + لإضافة ملاحظة',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                );
              } else {
                return ListView.builder(
                  itemCount: notesController.filteredNotes.length,
                  itemBuilder: (context, index) {
                    final Note note = notesController.filteredNotes[index];
                    return CustomNoteItem(note: note);
                  },
                );
              }
            }),
          ),
        ],
      ),
      floatingActionButton: const AddNoteButton(),
    );
  }
}