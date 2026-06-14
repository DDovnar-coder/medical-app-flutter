import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/customemailfield.dart';
import 'package:flutter_application_1/widgets/custompasswordfield.dart';
import 'package:flutter_application_1/widgets/primary.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '/widgets/custombutton.dart';

class LoginScreen extends StatefulWidget {
  final bool isHello;

  const LoginScreen({super.key, this.isHello = false});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 35),
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      style: IconButton.styleFrom(
                        padding: EdgeInsets.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                      ),
                      icon: Icon(
                        Icons.arrow_back_ios,
                        color: AppColors.mainBlueColor,
                      ),
                    ),
                    const SizedBox(width: 80),
                    Text(
                      widget.isHello ? 'Hello!' : 'Log in',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: AppColors.mainBlueColor,
                      ),
                    ),
                  ],
                ),
                !widget.isHello
                    ? const SizedBox(height: 35)
                    : const SizedBox(height: 64),
                const Text(
                  'Welcome',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: AppColors.mainBlueColor,
                  ),
                ),
                const SizedBox(height: 12),
                if (!widget.isHello)
                  const Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w300,
                      color: AppColors.colorTextBlack,
                    ),
                  ),
                const SizedBox(height: 47),
                const Text(
                  'Email or Mobile Number',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 12),
                const CustomEmailField(),
                const SizedBox(height: 20),
                const Text(
                  'Password',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 12),
                const CustomPasswordField(),
                const SizedBox(height: 9),
                Align(
                  alignment: AlignmentGeometry.topRight,
                  child: TextButton(
                    onPressed: () => context.push('/set-password'),
                    child: Text(
                      'Forget Password',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.mainBlueColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Center(
                  child: Column(
                    children: [
                      PrimaryButton(
                        text: 'Log In',
                        onPressed: () => context.go('/home'),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        widget.isHello ? 'or' : 'or sign up with',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                          color: AppColors.colorTextBlack,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 9,
                        children: [
                          if (!widget.isHello) ...[
                            CustomButton(
                              icon: SvgPicture.asset(
                                'assets/images/icons/google.svg',
                                width: 18,
                                height: 18,
                              ),
                            ),
                            CustomButton(
                              icon: SvgPicture.asset(
                                'assets/images/icons/facebook.svg',
                                width: 18,
                                height: 18,
                              ),
                            ),
                          ],
                          CustomButton(
                            icon: const Icon(
                              Icons.fingerprint,
                              color: AppColors.mainBlueColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 38),
                      Text.rich(
                        TextSpan(
                          text: 'Don’t have an account? ',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                            color: AppColors.colorTextBlack,
                          ),
                          children: [
                            TextSpan(
                              text: 'Sign up',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: AppColors.mainBlueColor,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () =>
                                    Navigator.pushNamed(context, '/signUp'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
