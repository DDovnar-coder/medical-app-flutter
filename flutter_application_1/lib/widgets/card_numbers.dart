import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CustomCardNumbersField extends StatefulWidget {
  final String? Function(String?)? validator;
  final TextEditingController? controller;

  const CustomCardNumbersField({super.key, this.validator, this.controller});

  @override
  State<CustomCardNumbersField> createState() => _CustomCardNumbersFieldState();
}

class _CustomCardNumbersFieldState extends State<CustomCardNumbersField> {
  final maskFormatter = MaskTextInputFormatter(
    mask: '### ### ### ##',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: widget.validator,
      inputFormatters: [maskFormatter],
      controller: widget.controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 10,
        ),
        hintText: '000 000 000 00',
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
