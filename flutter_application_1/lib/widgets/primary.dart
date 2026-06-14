import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double fontSize;
  final double width;
  final double height;
  final EdgeInsetsGeometry? padding;
  final bool? isSelected;
  final Color? color;
  final Color? colorText;
  final bool isLoading;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.fontSize = 24,
    this.width = 200,
    this.height = 45,
    this.padding,
    this.isSelected,
    this.color,
    this.colorText,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: isLoading ? null : onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: color ?? AppColors.mainBlueColor,
        disabledBackgroundColor: color ?? AppColors.mainBlueColor,
        padding: padding ?? EdgeInsets.zero,
        minimumSize: Size(width, height),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(30)),
        ),
      ),
      child: isLoading
          ? const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2.5,
              ),
            )
          : Text(
              text,
              style: TextStyle(
                color: colorText ?? Colors.white,
                fontSize: fontSize,
                fontWeight: FontWeight.w500,
                height: 1.0,
              ),
            ),
    );
  }
}
