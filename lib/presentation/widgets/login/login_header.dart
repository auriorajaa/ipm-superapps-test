import 'package:flutter/material.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Get actual screen dimensions
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final topPadding = MediaQuery.of(context).padding.top;

    // Calculate responsive sizes based on screen dimensions
    final logoScale = (screenWidth / 430).clamp(0.75, 1.15);
    final biLogoWidth = 140.0 * logoScale;
    final biLogoHeight = 45.0 * logoScale;
    final ipmLogoWidth = 100.0 * logoScale;
    final ipmLogoHeight = 95.0 * logoScale;

    // Header height is percentage of screen height
    double headerHeightRatio;
    if (screenHeight < 640) {
      headerHeightRatio = 0.30;
    } else if (screenHeight < 700) {
      headerHeightRatio = 0.31;
    } else if (screenHeight < 800) {
      headerHeightRatio = 0.33;
    } else {
      headerHeightRatio = 0.34;
    }

    final headerHeight = screenHeight * headerHeightRatio;

    // Gradient takes 70% of header, leaving 30% for IPM logo to overlap
    final gradientHeight = headerHeight * 0.70;

    // Calculate top padding for BI logo to be centered in gradient (including status bar)
    final biLogoTopPadding = topPadding + (gradientHeight - topPadding - biLogoHeight) / 2;

    return SizedBox(
      height: headerHeight,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Gradient background - extends to top of screen including status bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: gradientHeight,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [Color(0xFF036067), Color(0xFF00949F)],
                ),
              ),
              child: Opacity(
                opacity: 0.24,
                child: Image.asset(
                  'assets/images/ipm_login_bg.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // BI Logo - centered vertically in gradient (accounting for status bar)
          Positioned(
            top: biLogoTopPadding,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                'assets/images/bi_logo.png',
                width: biLogoWidth,
                height: biLogoHeight,
              ),
            ),
          ),

          // IPM Logo - positioned exactly at gradient bottom edge
          Positioned(
            top: gradientHeight - (ipmLogoHeight / 2),
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                'assets/images/ipm_logo.png',
                width: ipmLogoWidth,
                height: ipmLogoHeight,
              ),
            ),
          ),
        ],
      ),
    );
  }
}