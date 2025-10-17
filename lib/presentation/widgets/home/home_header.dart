import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final headerHeight = screenHeight * 0.25;

    return Container(
      height: headerHeight,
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
    );
  }
}