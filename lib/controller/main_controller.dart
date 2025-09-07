import 'package:flutter/material.dart';

import '../helper/local_storage.dart';

class MainController {
  static getCredentials() async {
    debugPrint("""
        Get ChatGpt Api Key ↙️
        ${LocalStorage.getChatGptApiKey()},
        """);
  }
}
