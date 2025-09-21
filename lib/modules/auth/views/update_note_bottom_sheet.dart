// lib/modules/auth/views/update_note_bottom_sheet.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_notes/data/models/note_model.dart';
import 'package:new_notes/modules/home/controllers/notes_controller.dart';
import 'package:new_notes/modules/auth/widgets/custom_button.dart';
import 'package:new_notes/modules/auth/widgets/custom_text_field.dart';

class UpdateNoteBottomSheet extends StatelessWidget {
  final Note note;
  const UpdateNoteBottomSheet({required this.note, super.key});

  @override
  Widget build(BuildContext context) {
    final NotesController notesController = Get.find<NotesController>();
    final TextEditingController titleController =
    TextEditingController(text: note.title);
    final TextEditingController contentController =
    TextEditingController(text: note.content);

    return SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextField(
              controller: titleController,
              labelText: 'عنوان الملاحظة',
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: contentController,
              labelText: 'محتوى الملاحظة',
              maxLines: 5,
            ),
            const SizedBox(height: 24),
            CustomButton(
              text: 'تعديل',
              onPressed: () {
                notesController.updateNote(
                  Note(
                    id: note.id,
                    title: titleController.text,
                    content: contentController.text,
                    date: note.date,
                  ),
                );
                Get.back(); // إغلاق النافذة
              },
            ),
          ],
        ),
      ),
    );
  }
}