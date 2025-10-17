import 'package:flutter/material.dart';

class LoginButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isEnabled;
  final double buttonHeight;
  final double buttonFontSize;

  const LoginButton({
    Key? key,
    required this.onPressed,
    required this.isLoading,
    required this.isEnabled,
    required this.buttonHeight,
    required this.buttonFontSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: buttonHeight,
      child: ElevatedButton(
        onPressed: (isLoading || !isEnabled) ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF036067),
          disabledBackgroundColor: Colors.grey[400],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        child: isLoading
            ? SizedBox(
          height: buttonHeight * 0.4,
          width: buttonHeight * 0.4,
          child: const CircularProgressIndicator(
            strokeWidth: 2.5,
            color: Colors.white,
          ),
        )
            : FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            "Masuk",
            style: TextStyle(
              fontSize: buttonFontSize,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }
}