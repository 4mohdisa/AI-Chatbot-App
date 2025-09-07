import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'network_client.dart';

class ApiServices {
  static var client = http.Client();

  static Future<String> generateResponse(String prompt) async {
    NetworkClient networkClient = NetworkClient();
    // TODO: Add your OpenAI API key here or use environment variables
    // Get your API key from: https://platform.openai.com/api-keys
    String openApiKey = 'YOUR_OPENAI_API_KEY_HERE';
    Map paramData = {
      "model": "gpt-3.5-turbo",
      "messages": [
        {
          "role": "user",
          "content": prompt,
        },
      ]
    };
    String body = jsonEncode(paramData);
    Map<String, dynamic> bodyMap = jsonDecode(body);
    debugPrint(body.toString());
    final res = await networkClient.post(
      "${BASE_URL}chat/completions",
      // TODO
      bodyMap,
      token: openApiKey,
    );
    log('RESPONSEDATATEST : ${res.statusCode}');
    log('RESPONSEDATATEST : ${res.data}');
    Map<String, dynamic> mp = jsonDecode(res.toString());
    log('RESPONSEDATATEST : $mp');
    // if (mp['choices'].length > 0) {

    //   }
    log(mp['choices'][0]['message']['content']);

    // Do something with the response
    // Map<String, dynamic> newresponse =
    //     jsonDecode(utf8.decode(response.bodyBytes));

    return mp['choices'][0]['message']['content'];
  }
}
