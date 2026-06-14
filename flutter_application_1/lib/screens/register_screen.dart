import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/primary.dart';
import 'package:flutter_application_1/widgets/secondary.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/images/logos/logo-bg-blue.svg',
              width: 130,
              height: 130,
            ),
            const SizedBox(height: 19),
            Text(
              'Skin\nFirst',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.w100,
                color: AppColors.mainBlueColor,
                height: 0.9,
              ),
            ),
            const SizedBox(height: 17),
            Text(
              'Dermatology center',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.mainBlueColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 84),
            const SizedBox(
              width: 300,
              child: Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w300,
                  color: AppColors.colorTextBlack,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 36),
            PrimaryButton(
              text: 'Log in',
              onPressed: () => context.push('/login'),
            ),
            const SizedBox(height: 7),
            SecondaryButton(
              text: 'Sign Up',
              onPressed: () => context.push('/sign-up'),
            ),
          ],
        ),
      ),
    );
  }
}
