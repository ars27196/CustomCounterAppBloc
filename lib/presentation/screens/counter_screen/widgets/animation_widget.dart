import 'package:flutter/material.dart';
import 'package:simple_animations/simple_animations.dart';

class AnimationWidget extends StatelessWidget {
  const AnimationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final startColor = Theme.of(context).brightness == Brightness.light 
        ? Color(0xffE3F2FD) 
        : Color(0xff0D47A1);
    final endColor = Theme.of(context).brightness == Brightness.light 
        ? Color(0xffBBDEFB) 
        : Color(0xffF1565C0);
    
    return MirrorAnimationBuilder<Color?>(
      tween: ColorTween(begin: startColor, end: endColor), // define tween
      duration: const Duration(seconds: 5), // define duration
      
      builder: (context, value, _) {
        return Container(
          color: value, // use animated color
          // width: 100,
          // height: 100,
        );
      },
    );
  }
}