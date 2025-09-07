import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';

import '../custom_color.dart';

class Themes {
  final _box = GetStorage();
  final _key = 'isDarkMode';

  _saveThemeToBox(bool isDarkMode) => _box.write(_key, isDarkMode);

  bool _loadThemeFromBox() => _box.read(_key) ?? false;

  ThemeMode get theme => _loadThemeFromBox() ? ThemeMode.dark : ThemeMode.light;

  void switchTheme() {
    Get.changeThemeMode(_loadThemeFromBox() ? ThemeMode.light : ThemeMode.dark);
    _saveThemeToBox(!_loadThemeFromBox());
  }

  static final light = ThemeData.light().copyWith(
    primaryColor: CustomColor.blackColor,
    scaffoldBackgroundColor: Colors.white,
    brightness: Brightness.light,
    appBarTheme: const AppBarTheme(
        color: CustomColor.whiteColor,
        iconTheme: IconThemeData(color: CustomColor.primaryColor)),
    textTheme: ThemeData.dark().textTheme.apply(
          bodyColor: Colors.white,
          fontFamily: GoogleFonts.josefinSans().fontFamily,
        ),
  );

  static final dark = ThemeData.dark().copyWith(
    primaryColor: CustomColor.whiteColor,
    scaffoldBackgroundColor: const Color(0xFF081C2C),
    brightness: Brightness.dark,
    appBarTheme: const AppBarTheme(
        color: CustomColor.bgColor,
        iconTheme: IconThemeData(color: CustomColor.whiteColor)),
    textTheme: ThemeData.dark().textTheme.apply(
          bodyColor: Colors.white,
          fontFamily: GoogleFonts.josefinSans().fontFamily,
        ),
  );
}
