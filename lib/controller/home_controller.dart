import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '/widgets/api/toast_message.dart';
import '../helper/local_storage.dart';
import '../routes/routes.dart';
import '../utils/language/english.dart';
import '../utils/strings.dart';

class HomeController extends GetxController {
  var selectedLanguage = "".obs;

  onChangeLanguage(var language, int index) {
    selectedLanguage.value = language;
    if (index == 0) {
      LocalStorage.saveLanguage(
        langSmall: 'en',
        langCap: 'US',
        languageName: English.english,
      );
      // languageStateName = English.english;
    } else if (index == 1) {
      LocalStorage.saveLanguage(
        langSmall: 'sp',
        langCap: 'SP',
        languageName: English.spanish,
      );
      // languageStateName = English.spanish;
    } else if (index == 2) {
      LocalStorage.saveLanguage(
        langSmall: 'ar',
        langCap: 'AR',
        languageName: English.arabic,
      );
      // languageStateName = English.arabic;
    } else if (index == 3) {
      LocalStorage.saveLanguage(
        langSmall: 'bn',
        langCap: 'BN',
        languageName: English.bengali,
      );
      // languageStateName = English.bengali;
    } else if (index == 4) {
      LocalStorage.saveLanguage(
        langSmall: 'hn',
        langCap: 'HN',
        languageName: English.hindi,
      );
      // languageStateName = English.hindi;
    }
  }

  final List<String> moreList = [
    Strings.english,
    Strings.spanish,
    Strings.arabic,
    Strings.bengali,
    Strings.hindi,
  ];

  final List<String> menuList = [
    Strings.supportAndFeedback,
    Strings.deleteAccount
  ];

  logout() {
    _removeStorage();
    Get.offAllNamed(Routes.loginScreen);
  }

  deleteAccount() async {
    debugPrint("_________________________________");

    debugPrint("_________________________________");

    debugPrint("_______________DELETE USER DATA__________________");

    debugPrint("_______________DELETE USER AUTH__________________");

    _removeStorage();

    debugPrint("_______________LOCAL STORAGE CLEAR__________________");

    ToastMessage.success("Delete Successfully!");
    Get.offAllNamed(Routes.splashScreen);
  }

  _removeStorage() {
    LocalStorage.logout();
  }
}
