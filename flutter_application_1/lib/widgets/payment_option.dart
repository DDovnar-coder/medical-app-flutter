import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/radio_box.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaymentOption extends StatelessWidget {
  final String img;
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const PaymentOption({
    super.key,
    required this.img,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18),
        dense: true,
        tileColor: AppColors.bgTextField,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        leading: SvgPicture.asset(img),
        title: Text(
          text,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w400,
            color: AppColors.opacityBlue,
            height: 1.0,
          ),
        ),
        trailing: RadioBox(
          isSelected: selected,
          onTap: onTap,
          size: 24,
          color: AppColors.mainBlueColor,
        ),
      ),
    );
  }
}
