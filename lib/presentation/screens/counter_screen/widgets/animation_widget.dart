import 'package:flutter/material.dart';
import 'package:simple_animations/simple_animations.dart';
import '../../../../core/themes/app_theme.dart';

class AnimationWidget extends StatelessWidget {
  const AnimationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final startColor = Theme.of(context).brightness == Brightness.light 
        ? AppTheme.lightPrimaryColor 
        : AppTheme.darkPrimaryColor;
    final endColor = Theme.of(context).brightness == Brightness.light 
        ? AppTheme.lightAccentColor 
        : AppTheme.darkAccentColor;
    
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