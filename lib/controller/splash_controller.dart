import 'dart:async';
import 'dart:ui';

import 'package:get/get.dart';

import '../helper/local_storage.dart';
import '../routes/routes.dart';
import 'main_controller.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    var languageList = LocalStorage.getLanguage();
    var locale = Locale(languageList[0], languageList[1]);

    Get.updateLocale(locale);

    MainController.getCredentials();

    _goToScreen();

    super.onReady();
  }

  _goToScreen() async {
    Timer(const Duration(seconds: 3), () {
      LocalStorage.isLoggedIn()
          ? LocalStorage.showAdPermissioned()
              ? LocalStorage.getSubscriptionStatus()
                  ? Get.offAndToNamed(Routes.homeScreen)
                  : Get.offAndToNamed(Routes.homeScreen)
              : Get.offAndToNamed(Routes.homeScreen)
          : Get.offAndToNamed(Routes.homeScreen);
    });
  }
}
