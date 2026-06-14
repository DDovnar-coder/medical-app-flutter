import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/theme/app_colors.dart';

class CustomAgeField extends StatefulWidget {
  final String? Function(String?)? validator;
  final String? hintText;

  const CustomAgeField({super.key, this.hintText, this.validator});

  @override
  State<CustomAgeField> createState() => _CustomAgeFieldState();
}

class _CustomAgeFieldState extends State<CustomAgeField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: widget.validator,
      cursorColor: AppColors.opacityBlue,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(3),
      ],
      decoration: InputDecoration(
        isDense: true,
        contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        hintText: widget.hintText ?? '30',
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
