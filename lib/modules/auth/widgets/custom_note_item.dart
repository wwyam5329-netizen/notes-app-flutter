// lib/modules/auth/widgets/custom_note_item.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_notes/data/models/note_model.dart';
import 'package:new_notes/modules/home/controllers/notes_controller.dart';
import 'package:new_notes/modules/auth/views/update_note_bottom_sheet.dart'; // هذا هو السطر الجديد

class CustomNoteItem extends StatelessWidget {
  final Note note;
  final NotesController _notesController = Get.find<NotesController>();

  CustomNoteItem({
    super.key,
    required this.note,
  });

  final List<Color> cardColors = [
    Colors.amberAccent,
    Colors.lightBlueAccent,
    Colors.deepOrangeAccent,
    Colors.purple,
    Colors.indigo
  ];

  @override
  Widget build(BuildContext context) {
    final int colorIndex = note.id! % cardColors.length;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardColors[colorIndex].withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: cardColors[colorIndex],
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    note.title,
                    style: GoogleFonts.cairo(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () {
                        // دالة التعديل
                        Get.bottomSheet(
                          UpdateNoteBottomSheet(note: note),
                          backgroundColor: Theme.of(context).colorScheme.background,
                        );
                      },
                      child: Icon(
                        Icons.edit,
                        color: Theme.of(context).colorScheme.onBackground,
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        // دالة الحذف
                        _notesController.deleteNote(note.id!);
                      },
                      child: Icon(
                        Icons.delete,
                        color: Theme.of(context).colorScheme.onBackground,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              note.content,
              style: GoogleFonts.cairo(
                fontSize: 16,
                color: Theme.of(context).colorScheme.onBackground.withOpacity(0.8),
              ),
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Text(
              note.date,
              style: GoogleFonts.cairo(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}