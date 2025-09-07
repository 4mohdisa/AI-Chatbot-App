// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../controller/chat_controller.dart';
import '../helper/local_storage.dart';
import '../model/chat_model/chat_model.dart';
import '../utils/custom_color.dart';
import '../utils/dimensions.dart';

class ChatMessageWidget extends StatelessWidget {
  final controller = Get.put(ChatController());

  ChatMessageWidget(
      {super.key,
      required this.text,
      required this.onSpeech,
      required this.onStop,
      required this.index,
      required this.chatMessageType});

  final String text;
  final int index;
  final ChatMessageType chatMessageType;
  final VoidCallback onSpeech, onStop;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: chatMessageType == ChatMessageType.bot
            ? MainAxisAlignment.start
            : MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _robotIcon(),
          _chatBody(context),
          _userIcon(context),
        ],
      ),
    );
  }

  _chatBody(BuildContext context) {
    return Expanded(
      flex: text.length < 20 ? 0 : 1,
      child: GestureDetector(
        onTap: onStop,
        onLongPress: () async {
          await Clipboard.setData(
            ClipboardData(
              text: text,
            ),
          );

          const snackBar = SnackBar(
            content: Text(
              'Address Copied Succcessfully',
              style: TextStyle(color: Colors.white),
            ),
            backgroundColor: Colors.black,
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
              color: chatMessageType == ChatMessageType.bot
                  ? Get.isDarkMode
                      ? CustomColor.primaryColor.withOpacity(0.2)
                      : CustomColor.primaryColor
                  : Get.isDarkMode
                      ? Colors.white.withOpacity(0.5)
                      : Colors.black.withOpacity(0.2),
              borderRadius: BorderRadius.only(
                bottomRight: const Radius.circular(15),
                bottomLeft: const Radius.circular(15),
                topRight: Radius.circular(
                    chatMessageType == ChatMessageType.user ? 0 : 15),
                topLeft: Radius.circular(
                    chatMessageType == ChatMessageType.bot ? 0 : 15),
              )),
          child: Column(
            children: [
              Text(
                text,
                style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: Dimensions.defaultTextSize * 1.5,
                    color: chatMessageType == ChatMessageType.bot
                        ? CustomColor.whiteColor
                        : Theme.of(context).primaryColor),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _userIcon(BuildContext context) {
    return Expanded(
        flex: 0,
        child: chatMessageType == ChatMessageType.user
            ? LocalStorage.isLoggedIn()
                ? Container(
                    margin:
                        EdgeInsets.symmetric(horizontal: Dimensions.widthSize),
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.blue,
                    ),
                    child: SvgPicture.asset(
                      'assets/openai.svg',
                      color: Colors.black,
                    ),
                  )
                : Container(
                    margin:
                        EdgeInsets.symmetric(horizontal: Dimensions.widthSize),
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.blue,
                    ),
                    child: const Icon(
                      Icons.person,
                      color: Colors.white,
                    ),
                  )
            : Column(
                children: [
                  IconButton(
                      onPressed: onSpeech,
                      icon: Obx(() => Icon(
                            Icons.record_voice_over_outlined,
                            color: controller.isSpeechLoading
                                ? controller.voiceSelectedIndex.value == index
                                    ? CustomColor.primaryColor
                                    : Get.isDarkMode
                                        ? Colors.white24
                                        : Colors.black26
                                : Get.isDarkMode
                                    ? Colors.white24
                                    : Colors.black26,
                          ))),
                  IconButton(
                      onPressed: () async {
                        await Clipboard.setData(
                          ClipboardData(
                            text: text,
                          ),
                        );

                        const snackBar = SnackBar(
                          content: Text(
                            'Message Copied Succcessfully',
                            style: TextStyle(color: Colors.white),
                          ),
                          backgroundColor: Colors.black,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(snackBar);
                      },
                      icon: Icon(
                        Icons.copy,
                        color: controller.isSpeechLoading
                            ? controller.voiceSelectedIndex.value == index
                                ? CustomColor.primaryColor
                                : Get.isDarkMode
                                    ? Colors.white24
                                    : Colors.black26
                            : Get.isDarkMode
                                ? Colors.white24
                                : Colors.black26,
                      )),
                  IconButton(
                      onPressed: () {
                        Share.share(text);
                      },
                      icon: Icon(
                        Icons.share,
                        color: controller.isSpeechLoading
                            ? controller.voiceSelectedIndex.value == index
                                ? CustomColor.primaryColor
                                : Get.isDarkMode
                                    ? Colors.white24
                                    : Colors.black26
                            : Get.isDarkMode
                                ? Colors.white24
                                : Colors.black26,
                      )),
                ],
              ));
  }

  _robotIcon() {
    return Expanded(
      flex: 0,
      child: chatMessageType == ChatMessageType.bot
          ? Container(
              margin: EdgeInsets.symmetric(horizontal: Dimensions.widthSize),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                child: SvgPicture.asset(
                  'assets/openai.svg',
                  color: Colors.black,
                  width: 20,
                ),
              ),
            )
          : SizedBox(width: Dimensions.widthSize * 5),
    );
  }
}
