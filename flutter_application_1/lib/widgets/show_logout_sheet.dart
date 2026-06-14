import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/primary.dart';
import 'package:flutter_application_1/widgets/secondary.dart';
import 'package:go_router/go_router.dart';

void showLogoutSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    useRootNavigator: true,
    barrierColor: AppColors.mainBlueColor.withValues(alpha: 0.54),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    backgroundColor: Colors.white,
    builder: (context) => Padding(
      padding: const EdgeInsets.only(top: 30, right: 30, bottom: 80, left: 30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Logout',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w500,
              color: AppColors.mainBlueColor,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'are you sure you want to log out?',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
          ),
          const SizedBox(height: 20),
          Row(
            spacing: 11,
            children: [
              Expanded(
                child: SecondaryButton(
                  text: 'Cancel',
                  onPressed: () => context.pop(),
                  fontSize: 20,
                  height: 40,
                ),
              ),
              Expanded(
                child: PrimaryButton(
                  text: 'Yes, Logout',
                  onPressed: () {},
                  fontSize: 20,
                  height: 40,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
