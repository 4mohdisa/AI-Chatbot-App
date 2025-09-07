import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:simple_animations/simple_animations.dart';

import '../../utils/assets.dart';
import '../../utils/custom_color.dart';
import '../../utils/dimensions.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Align(
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            PlayAnimationBuilder(
              tween: Tween(begin: 0.2, end: 1.0),
              duration: const Duration(milliseconds: 1500),
              builder: (context, value, child) {
                return Transform.scale(
                  scale: value,
                  child: Opacity(
                    opacity: value,
                    child: SvgPicture.asset(
                      Assets.bot,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(
              height: 50,
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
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
            )
          ],
        ),
      ),
    );
  }
}
