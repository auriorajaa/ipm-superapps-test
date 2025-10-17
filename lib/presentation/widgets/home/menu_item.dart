import 'package:flutter/material.dart';

class MenuItem extends StatelessWidget {
  final Widget iconWidget;
  final String label;
  final VoidCallback onTap;

  const MenuItem({
    Key? key,
    required this.iconWidget,
    required this.label,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 200;
        final containerSize = isMobile ? 60.0 : 80.0;
        final iconSize = isMobile ? 45.0 : 60.0;
        final fontSize = isMobile ? 10.0 : 12.0;

        return GestureDetector(
          onTap: onTap,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: containerSize,
                height: containerSize,
                decoration: BoxDecoration(
                  color: const Color(0xFFE7F3F5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: SizedBox(
                    width: iconSize,
                    height: iconSize,
                    child: iconWidget,
                  ),
                ),
              ),
              SizedBox(height: isMobile ? 4 : 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: fontSize,
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
