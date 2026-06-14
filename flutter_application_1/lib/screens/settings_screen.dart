import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/appbar_doctors.dart';
import 'package:flutter_application_1/widgets/profile_menu_model.dart';

import '../data/profile_menu_item_data.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = buildSettingMenuTile(context);

    return Scaffold(
      appBar: AppbarDoctorsScreens(
        heading: 'Settings',
        showDoctorsButtons: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            const SizedBox(height: 30),
            Expanded(
              child: ListView.separated(
                itemCount: items.length,
                itemBuilder: (_, index) => ProfileMenuTile(
                  item: items[index],
                  bgColorIcon: Colors.transparent,
                  colorButtonArrow: AppColors.mainBlueColor,
                ),
                separatorBuilder: (_, __) => const SizedBox(height: 25),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
