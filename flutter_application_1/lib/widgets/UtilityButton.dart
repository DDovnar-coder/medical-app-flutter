import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';

class UtilityButton extends StatefulWidget {
  final double width;
  final double height;
  final String img;
  final String? imgActive;
  final String? text;
  final Object? color;
  final VoidCallback? onCallBack;

  const UtilityButton({
    super.key,
    this.width = 11,
    this.height = 11,
    required this.img,
    this.imgActive,
    this.text,
    this.color = AppColors.mainBlueColor,
    this.onCallBack,
  });

  @override
  State<UtilityButton> createState() => _UtilityButtonState();
}

class _UtilityButtonState extends State<UtilityButton> {
  bool _isPressed = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        print('click');
        setState(() {
          _isPressed = !_isPressed;
        });
      },
      child: Container(
        width: widget.width,
        height: widget.height,
        padding: widget.text != null
            ? EdgeInsets.zero
            : const EdgeInsets.symmetric(vertical: 3, horizontal: 2),
        decoration: BoxDecoration(
          color: widget.img == '' ? widget.color as Color : Colors.white,
          borderRadius: widget.text != null ? BorderRadius.circular(13) : null,
          shape: widget.text != null ? BoxShape.rectangle : BoxShape.circle,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              _isPressed && widget.imgActive != null
                  ? widget.imgActive!
                  : widget.img,
            ),
            if (widget.text != null) ...[
              const SizedBox(width: 4),
              Text(
                widget.text!,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w300,
                  color: widget.img == ''
                      ? Colors.white
                      : AppColors.mainBlueColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
