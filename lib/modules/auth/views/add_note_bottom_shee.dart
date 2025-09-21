import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_notes/data/models/note_model.dart';
import 'package:new_notes/modules/home/controllers/notes_controller.dart';
import 'package:new_notes/modules/auth/widgets/custom_button.dart';
import 'package:new_notes/modules/auth/widgets/custom_text_field.dart';
import 'package:intl/intl.dart';
import 'package:new_notes/modules/auth/views/notes_view.dart';


class AddNoteBottomSheet extends StatelessWidget {
  const AddNoteBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final NotesController notesController = Get.find<NotesController>();
    final TextEditingController titleController = TextEditingController();
    final TextEditingController contentController = TextEditingController();

    void _addNote() {
      if (titleController.text.trim().isNotEmpty && contentController.text.trim().isNotEmpty) {
        notesController.addNote(
          Note(
            title: titleController.text.trim(),
            content: contentController.text.trim(),
            date: DateFormat('yyyy-MM-dd').format(DateTime.now()),
          ),
        );
        Get.back();
      } else {
        Get.snackbar(
          'خطأ',
          'يجب ملء جميع الحقول',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
        );
      }
    }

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
              onSubmitted: (_) => _addNote(),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: contentController,
              labelText: 'محتوى الملاحظة',
              maxLines: 5,
              onSubmitted: (_) => _addNote(),
            ),
            const SizedBox(height: 24),
            CustomButton(
              text: 'إضافة',
              onPressed: _addNote,
            ),
          ],
        ),
      ),
    );
  }}
