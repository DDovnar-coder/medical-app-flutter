import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/profile_menu_model.dart';
import 'package:flutter_application_1/widgets/user_profile_header.dart';
import 'package:go_router/go_router.dart';

import '../data/profile_menu_item_data.dart';
import '../widgets/appbar_doctors.dart';

class MainProfileScreen extends StatelessWidget {
  const MainProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = buildProfileMenuItems(context);

    return Scaffold(
      appBar: AppbarDoctorsScreens(
        heading: 'My Profile',
        showDoctorsButtons: false,
        onBackTap: () => StatefulNavigationShell.of(context).goBranch(0),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            UserProfileHeader(isName: true),
            const SizedBox(height: 40),
            Expanded(
              child: ListView.separated(
                itemCount: items.length,
                itemBuilder: (_, index) => ProfileMenuTile(item: items[index]),
                separatorBuilder: (_, __) => const SizedBox(height: 10),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
