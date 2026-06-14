import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/doctors_data.dart';
import 'package:flutter_application_1/theme/app_colors.dart';

class CustomButton extends StatelessWidget {
  final Widget icon;
  final double width;
  final double height;
  final VoidCallback? onCallBack;
  final Doctor? doctor;
  final Color? bgColor;
  final EdgeInsets? edgeInsets;

  const CustomButton({
    super.key,
    required this.icon,
    this.width = 40,
    this.height = 40,
    this.onCallBack,
    this.doctor,
    this.bgColor,
    this.edgeInsets,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: bgColor ?? AppColors.background,
      ),
      child: IconButton(
        onPressed: onCallBack,
        icon: icon,
        style: IconButton.styleFrom(
          padding: edgeInsets ?? EdgeInsets.zero,
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      ),
    );
  }
}
