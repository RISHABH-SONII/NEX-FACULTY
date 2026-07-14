import 'package:flutter/material.dart';
import 'package:nexfaculty/nexfaculty/widgets/app_logo_common.dart';
import '../theme/app_screen.dart';

class ResponsiveBackgroundWrapper extends StatelessWidget {
  const ResponsiveBackgroundWrapper({
    super.key,
    required this.child,
    this.mobileBreakpoint = 1024,
    this.showLogo = true,
    this.logoAlignment = Alignment.topLeft,
    this.logoPadding,
  });

  final Widget child;
  final double mobileBreakpoint;

  /// Show / Hide logo
  final bool showLogo;

  /// Logo position
  final Alignment logoAlignment;

  /// Custom logo padding
  final EdgeInsets? logoPadding;

  @override
  Widget build(BuildContext context) {
    final screenWidth = AppScreen.width;

    final bool isDesktop = screenWidth >= mobileBreakpoint;

    final String backgroundImage = isDesktop
        ? 'assets/images/desktopLoginBackground.png'
        : 'assets/images/mobileLoginBackground.png';

    return Stack(
      fit: StackFit.expand,
      children: [
        /// Background
        Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            height: isDesktop
                ? AppScreen.height * 0.8
                : AppScreen.height,
            width: double.infinity,
            child: Image.asset(backgroundImage, fit: BoxFit.cover, scale: 0.65),
          ),
        ),

        /// Content + Logo
        SafeArea(
          child: Stack(
            children: [
              /// Logo
              if (showLogo)
                Align(
                  alignment: logoAlignment,
                  child: Padding(
                    padding:
                        logoPadding ??
                        EdgeInsets.only(
                          left: isDesktop ? 42 : 0,
                          top: isDesktop ? 24 : 0,
                        ),
                    child: AppLogo(),
                  ),
                ),

              Align(
                alignment: Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isDesktop ? 1200 : 600),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isDesktop ? 50 : 24,
                      vertical: isDesktop ? 40 : 24,
                    ),
                    child: child,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
