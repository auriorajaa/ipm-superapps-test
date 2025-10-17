import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FaceIdButton extends StatelessWidget {
  final VoidCallback onTap;
  final double size;
  final double iconSize;

  const FaceIdButton({
    Key? key,
    required this.onTap,
    required this.size,
    required this.iconSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFF036067),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(50),
          onTap: onTap,
          child: Center(
            child: SvgPicture.asset(
              'assets/images/face_id.svg',
              width: iconSize,
              height: iconSize,
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ),
    );
  }
}