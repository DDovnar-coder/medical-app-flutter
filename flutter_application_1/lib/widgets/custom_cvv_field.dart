import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';

class CustomCvvField extends StatefulWidget {
  final String? Function(String?)? validator;
  final TextEditingController? controller;

  const CustomCvvField({super.key, this.validator, this.controller});

  @override
  State<CustomCvvField> createState() => _CustomCvvFieldState();
}

class _CustomCvvFieldState extends State<CustomCvvField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: widget.validator,
      keyboardType: TextInputType.number,
      controller: widget.controller,
      decoration: InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 10,
        ),
        hintText: '0000',
        hintStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w400,
          color: AppColors.opacityBlue,
        ),
        filled: true,
        fillColor: AppColors.bgTextField,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: BorderSide.none,
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.red, width: 1),
        ),
      ),
      style: TextStyle(
        color: AppColors.opacityBlue,
        fontSize: 20,
        height: 1.0,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
