import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'db/db_helper.dart';
import 'modules/auth/views/splash_screen.dart';
import 'package:new_notes/modules/home/controllers/notes_controller.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_notes/routes/app_pages.dart';
import 'package:new_notes/routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DBHelper.initDb();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(NotesController());
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Notes App',
      theme: ThemeData(
        fontFamily: GoogleFonts.cairo().fontFamily,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        fontFamily: GoogleFonts.cairo().fontFamily,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.splash, // هنا تم التعديل
      getPages: AppPages.routes, // هنا تم التعديل
    );
  }
}