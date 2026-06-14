import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';

class CustomTextarea extends StatefulWidget {
  final Color? colorText;
  final Color? colorBg;
  final String? hintText;
  final Color? colorBorder;

  const CustomTextarea({
    super.key,
    this.colorText,
    this.colorBg,
    this.colorBorder,
    this.hintText,
  });

  @override
  State<CustomTextarea> createState() => _CustomTextareaState();
}

class _CustomTextareaState extends State<CustomTextarea> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLines: 5,
      keyboardType: TextInputType.multiline,
      decoration: InputDecoration(
        isDense: true,
        contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
        hintText: widget.hintText ?? 'Enter your Problem here...',
        hintStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w300,
          color: widget.colorText ?? AppColors.colorTextBlack,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(
            color: widget.colorBorder ?? AppColors.weakBlueColor,
            width: 1.0,
          ),
        ),
        filled: true,
        fillColor: widget.colorBg ?? Colors.transparent,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: AppColors.mainBlueColor, width: 1.5),
        ),
      ),
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w300,
        height: 1.0,
        color: AppColors.colorTextBlack,
      ),
    );
  }
}
