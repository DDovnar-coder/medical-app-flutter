import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/show_logout_sheet.dart';
import 'package:go_router/go_router.dart';

class ProfileMenuItem {
  final String title;
  final String iconPath;
  final VoidCallback? onTap;

  ProfileMenuItem({required this.title, required this.iconPath, this.onTap});
}

List<ProfileMenuItem> buildProfileMenuItems(BuildContext context) {
  return [
    ProfileMenuItem(
      title: 'Profile',
      iconPath: 'assets/images/icons/contacts.svg',
      onTap: () => context.pushNamed('profile_personal'),
    ),
    ProfileMenuItem(
      title: 'Favorite',
      iconPath: 'assets/images/icons/favorite-strong.svg',
    ),
    ProfileMenuItem(
      title: 'Payment Method',
      iconPath: 'assets/images/icons/wallet.svg',
      onTap: () => context.pushNamed('payment'),
    ),
    ProfileMenuItem(
      title: 'Privacy Policy',
      iconPath: 'assets/images/icons/lock.svg',
      onTap: () => context.pushNamed('privacy_policy'),
    ),
    ProfileMenuItem(
      title: 'Settings',
      iconPath: 'assets/images/icons/setting-strong.svg',
      onTap: () => context.pushNamed('profile_settings'),
    ),
    ProfileMenuItem(
      title: 'Help',
      iconPath: 'assets/images/icons/quetion-strong.svg',
      onTap: () => context.pushNamed('help'),
    ),
    ProfileMenuItem(
      title: 'Logout',
      iconPath: 'assets/images/icons/log-out.svg',
      onTap: () => showLogoutSheet(context),
    ),
  ];
}

List<ProfileMenuItem> buildSettingMenuTile(BuildContext context) {
  return [
    ProfileMenuItem(
      title: 'Notification setting',
      iconPath: 'assets/images/icons/lamp.svg',
      onTap: () => context.pushNamed('settings_notification'),
    ),
    ProfileMenuItem(
      title: 'Password manager',
      iconPath: 'assets/images/icons/key.svg',
      onTap: () => context.pushNamed('settings_password'),
    ),
    ProfileMenuItem(
      title: 'Delete account',
      iconPath: 'assets/images/icons/contacts.svg',
      onTap: () {},
    ),
  ];
}

List<ProfileMenuItem> buildHelpCenter(BuildContext context) {
  return [
    ProfileMenuItem(
      title: 'Customer Service',
      iconPath: 'assets/images/icons/headphone.svg',
    ),
    ProfileMenuItem(
      title: 'Website',
      iconPath: 'assets/images/icons/website.svg',
    ),
    ProfileMenuItem(
      title: 'Whatsapp',
      iconPath: 'assets/images/icons/whatsapp.svg',
    ),
    ProfileMenuItem(
      title: 'Facebook',
      iconPath: 'assets/images/icons/facebook.svg',
    ),
    ProfileMenuItem(
      title: 'Instagram',
      iconPath: 'assets/images/icons/instagram.svg',
    ),
  ];
}
