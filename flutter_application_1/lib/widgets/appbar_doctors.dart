import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';
import '../widgets/custombutton.dart';

class AppbarDoctorsScreens extends StatelessWidget
    implements PreferredSizeWidget {
  final VoidCallback? onBackTap;
  final double customHeight = 35.0;
  final String heading;
  final bool showDoctorsButtons;
  final bool showProfileButton;

  const AppbarDoctorsScreens({
    super.key,
    this.onBackTap,
    required this.heading,
    this.showDoctorsButtons = true,
    this.showProfileButton = false,
  });

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + customHeight);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: IconButton(
            onPressed: onBackTap ?? () => Navigator.of(context).pop(),
            icon: const Icon(
              Icons.arrow_back_ios,
              color: AppColors.mainBlueColor,
            ),
          ),
        ),
        title: Text(
          heading,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: AppColors.mainBlueColor,
          ),
        ),
        centerTitle: true,

        actions: [
          if (showDoctorsButtons) ...[
            CustomButton(
              icon: SvgPicture.asset('assets/images/icons/search-little.svg'),
              width: 23,
              height: 23,
            ),
            SizedBox(width: 5),
            Padding(
              padding: const EdgeInsets.only(right: 30),
              child: CustomButton(
                icon: SvgPicture.asset('assets/images/icons/filter-little.svg'),
                width: 23,
                height: 23,
              ),
            ),
          ],
          if (showProfileButton)
            Padding(
              padding: const EdgeInsets.only(right: 30),
              child: CustomButton(
                icon: SvgPicture.asset(
                  'assets/images/icons/setting.svg',
                  width: 12,
                  height: 12,
                  colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
                width: 21,
                height: 21,
                bgColor: AppColors.mainBlueColor,
              ),
            ),
        ],
      ),
    );
  }
}
