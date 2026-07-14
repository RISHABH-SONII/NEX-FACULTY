import 'package:flutter/material.dart';

import '../theme/app_screen.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final width = AppScreen.width;

    double logoWidth;

    if (width >= 1600) {
      logoWidth = 120;
    } else if (width >= 1200) {
      logoWidth = 80;
    } else if (width >= 768) {
      logoWidth = 120;
    } else if (width >= 480) {
      logoWidth = 100;
    } else {
      logoWidth = 80;
    }

    return Image.asset(
      'assets/images/appLogo.png',
      width: logoWidth,
      fit: BoxFit.contain,
    );
  }
}
