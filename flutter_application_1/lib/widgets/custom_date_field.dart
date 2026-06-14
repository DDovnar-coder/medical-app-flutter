import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CustomDateField extends StatefulWidget {
  final String? Function(String?)? validator;
  final TextEditingController? controller;

  const CustomDateField({super.key, this.validator, this.controller});

  @override
  State<CustomDateField> createState() => _CustomDateFieldState();
}

class _CustomDateFieldState extends State<CustomDateField> {
  final maskFormatter = MaskTextInputFormatter(
    mask: '##/##',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: widget.validator,
      controller: widget.controller,
      inputFormatters: [maskFormatter],
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 10,
        ),
        hintText: '04/28',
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
