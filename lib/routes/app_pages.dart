import 'package:get/get.dart';
import 'package:new_notes/modules/auth/views/splash_screen.dart';
import 'package:new_notes/modules/auth/views/notes_view.dart';
import 'package:new_notes/routes/app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: AppRoutes.notes,
      page: () => const NotesView(),
    ),
  ];
}