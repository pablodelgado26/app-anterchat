import 'package:antera_chat/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class CircleNavButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? fillColor;
  final Color? iconColor;
  final bool disabled;

  const CircleNavButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.fillColor = AppColors.primaryBlue,
    this.iconColor = AppColors.lightText,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (!disabled) onTap();
      },
      child: Opacity(
        opacity: disabled ? 0.4 : 1.0,
        child: Container(
          height: 64,
          width: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: fillColor,
          ),
          child: Icon(
            icon,
            color: iconColor,
            size: 28,
          ),
        ),
      ),
    );
  }
}
