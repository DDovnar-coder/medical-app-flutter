import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';

class CustomPasswordField extends StatefulWidget {
  final String? Function(String?)? validator;
  final TextEditingController? controller;

  const CustomPasswordField({super.key, this.validator, this.controller});

  @override
  State<CustomPasswordField> createState() => _CustomPasswordField();
}

class _CustomPasswordField extends State<CustomPasswordField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: _obscureText,
      controller: widget.controller,
      validator: widget.validator,
      cursorColor: AppColors.opacityBlue,
      decoration: InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 10,
        ),
        hintText: 'Password',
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
        suffixIcon: IconButton(
          icon: Icon(
            _obscureText
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: AppColors.opacityBlue,
          ),
          onPressed: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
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
