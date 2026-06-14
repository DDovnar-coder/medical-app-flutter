import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/profile_menu_item_data.dart';
import 'package:flutter_svg/svg.dart';

import '../theme/app_colors.dart';

class ProfileMenuTile extends StatelessWidget {
  final ProfileMenuItem item;
  final Color? bgColorIcon;
  final Color? colorButtonArrow;

  const ProfileMenuTile({
    super.key,
    required this.item,
    this.bgColorIcon,
    this.colorButtonArrow,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: item.onTap,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: bgColorIcon ?? AppColors.background,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              item.iconPath,
              colorFilter: ColorFilter.mode(
                AppColors.mainBlueColor,
                BlendMode.srcIn,
              ),
            ),
          ),

          const SizedBox(width: 21),
          Expanded(
            child: Text(
              item.title,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
            ),
          ),
          if (item.title != 'Logout')
            IconButton(
              onPressed: item.onTap,
              icon: Icon(
                Icons.arrow_forward_ios,
                color: colorButtonArrow ?? AppColors.background,
              ),
            ),
        ],
      ),
    );
  }
}
