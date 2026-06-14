import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/customemailfield.dart';
import 'package:flutter_application_1/widgets/custompasswordfield.dart';
import 'package:flutter_application_1/widgets/customphonenumberfield.dart';
import 'package:flutter_application_1/widgets/dateinputfield.dart';
import 'package:flutter_application_1/widgets/primary.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '/widgets/custombutton.dart';
import '../widgets/custon_name_field.dart';

class SignUpScreen extends StatefulWidget {
  final bool isHello;

  const SignUpScreen({super.key, this.isHello = false});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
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
                    const Text(
                      'New Account',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: AppColors.mainBlueColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 35),
                const Text(
                  'Full name',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 12),
                const CustonNameField(),
                const SizedBox(height: 18),
                const Text(
                  'Password',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 12),
                const CustomPasswordField(),
                const SizedBox(height: 18),
                const Text(
                  'Email',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 12),
                const CustomEmailField(),
                const SizedBox(height: 18),
                const Text(
                  'Mobile Number',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                PhoneInputExample(),
                const SizedBox(height: 18),
                const Text(
                  'Date of birth',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                DateInputField(),
                const SizedBox(height: 20),
                Center(
                  child: Column(
                    children: [
                      SizedBox(
                        width: 195,
                        child: const Text.rich(
                          TextSpan(
                            text: 'By continuing, you agree to ',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w300,
                              color: AppColors.colorTextBlack,
                            ),
                            children: [
                              TextSpan(
                                text: 'Terms of Use ',
                                style: TextStyle(
                                  color: AppColors.mainBlueColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              TextSpan(text: 'and '),
                              TextSpan(
                                text: 'Privacy Policy.',
                                style: TextStyle(
                                  color: AppColors.mainBlueColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 13),
                      PrimaryButton(
                        text: 'Sign Up',
                        onPressed: () => context.go('/home'),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'or sign up with',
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
                          text: 'already have an account? ',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                            color: AppColors.colorTextBlack,
                          ),
                          children: [
                            TextSpan(
                              text: 'Log in',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: AppColors.mainBlueColor,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.pushNamed(context, '/login');
                                },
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
