// ignore_for_file: unused_import

import 'package:get/get.dart';

import '../binding/splash_binding.dart';
import '../views/chat_screen.dart';
import '../views/home_screen.dart';
import '../views/image_screen.dart';
import '../views/splash_screen/splash_screen.dart';
import 'routes.dart';

class Pages {
  static var list = [
    GetPage(
      name: Routes.splashScreen,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.homeScreen,
      page: () => HomeScreen(),
    ),
    GetPage(
      name: Routes.chatScreen,
      page: () => ChatScreen(),
    ),
    GetPage(
      name: Routes.searchScreen,
      page: () => ImageScreen(),
    ),
  ];
}
