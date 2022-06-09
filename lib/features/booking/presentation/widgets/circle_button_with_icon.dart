import 'package:flutter/material.dart';

import '../../../../core/utils/colors.dart';

class CircleButton extends StatelessWidget {
   CircleButton(
      {super.key,
      required this.icon,
      this.imageIcon,
      required this.backgroundColor,
      this.onTap});

  final IconData icon;
  final Color backgroundColor;
  final VoidCallback? onTap;
  Widget? imageIcon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: backgroundColor,
        ),
        child: imageIcon ?? Icon(icon, color: white),
      ),
    );
  }
}
