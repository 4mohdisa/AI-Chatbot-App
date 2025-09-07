// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:simple_animations/simple_animations.dart';

import '/widgets/api/toast_message.dart';
import '../controller/home_controller.dart';
import '../helper/local_storage.dart';
import '../routes/routes.dart';
import '../utils/Flutter%20Theam/themes.dart';
import '../utils/assets.dart';
import '../utils/custom_color.dart';
import '../utils/dimensions.dart';
import '../utils/strings.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);

  final controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    RxBool isDark = Get.isDarkMode.obs;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          Visibility(
            visible: LocalStorage.isLoggedIn(),
            child: IconButton(
              onPressed: () {
                // _showMenuDialog(context);
              },
              icon: Icon(
                Icons.more_vert,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _pageIconAnTitle(context),
          _buttonsWidget(context, isDark),
          SizedBox(height: Dimensions.heightSize * 4)
        ],
      ),
      floatingActionButton: _floatingActionButton(isDark),
    );
  }

  _floatingActionButton(RxBool isDark) {
    return Padding(
      padding: const EdgeInsets.only(right: 10, bottom: 10),
      child: FloatingActionButton(
        onPressed: () {
          Themes().switchTheme();
          isDark.value = !isDark.value;
        },
        backgroundColor: CustomColor.primary,
        elevation: 0,
        child: Obx(() => Icon(
              isDark.value
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
              color: CustomColor.whiteColor,
              size: 35,
            )),
      ),
    );
  }

  _buttonsWidget(BuildContext context, isDark) {
    return Column(
      children: [
        Visibility(
            visible: LocalStorage.getChatStatus(),
            child: _buildContainer(context, isDark,
                title: Strings.chatWithAdBot,
                subTitle: Strings.chatWithAdBotSubTitle,
                iconPath: Assets.chat, onTap: () {
              Get.toNamed(Routes.chatScreen);
              if (LocalStorage.showAdPermissioned()) {
                Get.toNamed(Routes.chatScreen);
              } else {
                if (LocalStorage.getTextCount() <= 50) {
                  Get.toNamed(Routes.chatScreen);
                } else {
                  ToastMessage.error(
                      'Chat limit is over.\nBuy Subscription for continue');
                }
              }
            })),
        Visibility(
          visible: LocalStorage.getImageStatus(),
          child: _buildContainer(
            context,
            isDark,
            title: Strings.generateAnyImage,
            subTitle: Strings.generateAnyImageSubTitle,
            iconPath: Assets.image,
            onTap: () {
              if (LocalStorage.showAdPermissioned()) {
                Get.toNamed(Routes.searchScreen);
              } else {
                if (LocalStorage.getImageCount() <= 10) {
                  Get.toNamed(Routes.searchScreen);
                } else {
                  ToastMessage.error(
                      'Image limit is over.\nBuy Subscription for continue');
                }
              }
            },
          ),
        ),
        SizedBox(height: Dimensions.heightSize),
      ],
    );
  }

  _pageIconAnTitle(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          Assets.bot,
          width: 100,
          color: Theme.of(context).primaryColor,
        ),
        _animatedTextWidget(),
      ],
    );
  }

  _animatedTextWidget() {
    return Padding(
      padding: const EdgeInsets.only(top: 18.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          PlayAnimationBuilder(
            tween: IntTween(begin: 0, end: 4),
            duration: const Duration(milliseconds: 1000),
            delay: const Duration(milliseconds: 200),
            builder: (context, value, child) {
              return Text(
                'Chat'.substring(0, value),
                style: TextStyle(
                  fontSize: Dimensions.defaultTextSize * 3,
                  fontWeight: FontWeight.bold,
                  color: CustomColor.primary,
                ),
              );
            },
          ),
          PlayAnimationBuilder(
            tween: IntTween(begin: 0, end: 6),
            duration: const Duration(milliseconds: 1000),
            delay: const Duration(milliseconds: 1200),
            builder: (context, value, child) {
              return Text(
                'Gennie'.substring(0, value),
                style: TextStyle(
                  fontSize: Dimensions.defaultTextSize * 3,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).primaryColor,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  _buildContainer(BuildContext context, isDark,
      {required String title,
      required String subTitle,
      required VoidCallback onTap,
      required String iconPath}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        width: double.infinity,
        padding: EdgeInsets.all(Dimensions.defaultPaddingSize * 0.5),
        margin: EdgeInsets.symmetric(
          vertical: Dimensions.heightSize * 0.8,
          horizontal: Dimensions.widthSize * 3,
        ),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Dimensions.radius),
            border: Border.all(
                color: (isDark.value
                        ? CustomColor.whiteColor
                        : CustomColor.primary)
                    .withOpacity(0.4),
                width: 1)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 40,
              width: 50,
              child: SvgPicture.asset(
                iconPath,
                color: (isDark.value
                    ? CustomColor.whiteColor
                    : CustomColor.primary),
              ),
            ),
            SizedBox(width: Dimensions.widthSize),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    style: TextStyle(
                        color: (isDark.value
                            ? CustomColor.whiteColor
                            : CustomColor.primary),
                        fontWeight: FontWeight.w600,
                        fontSize: Dimensions.defaultTextSize * 1.8),
                  ),
                  SizedBox(height: Dimensions.heightSize * 0.5),
                  Text(
                    subTitle,
                    style: TextStyle(
                        color: (isDark.value
                                ? CustomColor.whiteColor
                                : Theme.of(context).primaryColor)
                            .withOpacity(0.4),
                        fontWeight: FontWeight.w500,
                        fontSize: Dimensions.defaultTextSize * 1.2),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
