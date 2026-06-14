import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppbarDoctorsScreens extends StatelessWidget
    implements PreferredSizeWidget {
  final double customHeight = 35;
  final String heading;

  const AppbarDoctorsScreens({super.key, required this.heading});

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + customHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      flexibleSpace: Padding(
        padding: EdgeInsets.only(top: customHeight),
        child: const SafeArea(child: SizedBox.shrink()),
      ),
      backgroundColor: AppColors.mainBlueColor,
      elevation: 0,
      automaticallyImplyLeading: false,
      leading: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
      ),
      title: Text(
        heading,
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      centerTitle: true,
    );
  }
}
