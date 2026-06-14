import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';

class CustomEmailField extends StatefulWidget {
  final String? hintText;

  const CustomEmailField({super.key, this.hintText});

  @override
  State<CustomEmailField> createState() => _CustomEmailField();
}

class _CustomEmailField extends State<CustomEmailField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: AppColors.opacityBlue,
      keyboardType: TextInputType.emailAddress,
      autofillHints: const [AutofillHints.email],
      decoration: InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 10,
        ),
        hintText: widget.hintText ?? 'example@example.com',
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
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Введите email';
        }
        final bool emailValid = RegExp(
          r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
        ).hasMatch(value);
        if (!emailValid) {
          return 'Введите корректный адрес (напр. user@gmail.com)';
        }
        return null;
      },
    );
  }
}
