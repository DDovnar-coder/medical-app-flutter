import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import 'custombutton.dart';

class AppbarChat extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBack;
  final VoidCallback? onPhoneCall;
  final VoidCallback? onVideoCall;

  const AppbarChat({
    super.key,
    required this.title,
    this.onBack,
    this.onPhoneCall,
    this.onVideoCall,
  });

  @override
  Size get preferredSize => const Size.fromHeight(78);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 78,
      leading: Padding(
        padding: const EdgeInsets.only(left: 30),
        child: GestureDetector(
          onTap: onBack ?? () => context.pop(),
          child: const Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      backgroundColor: AppColors.mainBlueColor,
      actions: [
        CustomButton(
          onCallBack: () => onPhoneCall,
          icon: SvgPicture.asset('assets/images/icons/phone.svg'),
          width: 23,
          height: 23,
          bgColor: Colors.white,
        ),
        const SizedBox(width: 9),
        Padding(
          padding: const EdgeInsets.only(right: 30),
          child: CustomButton(
            onCallBack: () => onPhoneCall,
            icon: SvgPicture.asset('assets/images/icons/video_call.svg'),
            width: 23,
            height: 23,
            bgColor: Colors.white,
          ),
        ),
      ],
    );
  }
}
