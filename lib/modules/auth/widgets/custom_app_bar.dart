// lib/modules/auth/widgets/custom_app_bar.dart

import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Function(String) onSearchChanged;

  const CustomAppBar({
    super.key,
    required this.title,
    required this.onSearchChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      centerTitle: true,
      actions: [
        IconButton(
          onPressed: () async {
            final String? result = await showSearch(
              context: context,
              delegate: NoteSearchDelegate(),
            );
            if (result != null) {
              onSearchChanged(result);
            }
          },
          icon: const Icon(Icons.search),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class NoteSearchDelegate extends SearchDelegate<String> {
  // لا حاجة لخاصية onSearchChanged هنا
  // سيتم التعامل معها في buildResults

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          if (query.isEmpty) {
            close(context, '');
          } else {
            query = '';
          }
        },
        icon: const Icon(Icons.clear),
      )
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, '');
      },
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    close(context, query);
    return Container();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    // يمكنك هنا عرض اقتراحات أو ملاحظات تتطابق مع كلمة البحث
    return Container();
  }
}