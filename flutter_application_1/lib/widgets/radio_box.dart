import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';

class RadioBox extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;
  final double size;
  final Color color;

  const RadioBox({
    super.key,
    required this.isSelected,
    required this.onTap,
    required this.size,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Container(
          width: size,
          height: size,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.mainBlueColor, width: 1),
            shape: BoxShape.circle,
          ),
          child: Container(
            width: size * 0.6,
            height: size * 0.6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.transparent,
              border: Border.all(color: AppColors.mainBlueColor, width: 1),
            ),
            child: AnimatedScale(
              duration: Duration(milliseconds: 150),
              scale: isSelected ? 1.0 : 0.0,
              curve: Curves.easeIn,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.mainBlueColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
