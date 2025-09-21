import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../views/add_note_bottom_shee.dart';

class AddNoteButton extends StatelessWidget {
  const AddNoteButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        Get.bottomSheet(
          const AddNoteBottomSheet(),
          backgroundColor: Theme.of(context).colorScheme.background,
        );
      },
      backgroundColor: Theme.of(context).colorScheme.primary,
      child: const Icon(Icons.add, color: Colors.white),
    );
  }
}