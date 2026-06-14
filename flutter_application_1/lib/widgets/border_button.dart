import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';

class BorderButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final double width;
  final double height;
  final bool isSelected;

  const BorderButton({
    super.key,
    required this.label,
    required this.onTap,
    required this.width,
    required this.height,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: isSelected
            ? AppColors.mainBlueColor
            : Colors.transparent,
        side: BorderSide(
          color: isSelected ? Colors.white : AppColors.weakBlueColor,
        ),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 5),
        minimumSize: Size(width, height),
      ),
      onPressed: onTap,
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w300,
          color: isSelected ? Colors.white : AppColors.opacityBlue,
        ),
      ),
    );
  }
}
