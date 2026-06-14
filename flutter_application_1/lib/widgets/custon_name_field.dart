import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';

class CustonNameField extends StatefulWidget {
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final String? hintText;

  const CustonNameField({
    super.key,
    this.hintText,
    this.validator,
    this.controller,
  });

  @override
  State<CustonNameField> createState() => _CustonNameField();
}

class _CustonNameField extends State<CustonNameField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: widget.validator,
      cursorColor: AppColors.opacityBlue,
      controller: widget.controller,
      keyboardType: TextInputType.name,
      decoration: InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 10,
        ),
        hintText: widget.hintText ?? 'Sergei Simonov',
        hintStyle: TextStyle(
          color: AppColors.opacityBlue,
          fontSize: 20,
          fontWeight: FontWeight.w400,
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
        fontWeight: FontWeight.w400,
        height: 1.0,
      ),
    );
  }
}
