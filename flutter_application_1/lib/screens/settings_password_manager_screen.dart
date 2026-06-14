import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/appbar_doctors.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_colors.dart';
import '../widgets/custompasswordfield.dart';
import '../widgets/primary.dart';

class SettingsPasswordManagerScreen extends StatefulWidget {
  const SettingsPasswordManagerScreen({super.key});

  @override
  State<SettingsPasswordManagerScreen> createState() =>
      _SettingsPasswordManagerScreenState();
}

class _SettingsPasswordManagerScreenState
    extends State<SettingsPasswordManagerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _newPasswordController = TextEditingController();

  @override
  void dispose() {
    _newPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      // final String newPassword = _newPasswordController.text;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppbarDoctorsScreens(
          heading: 'Password Manager',
          showDoctorsButtons: false,
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 35,
                    horizontal: 30,
                  ),
                  child: Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Current Password',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 7),
                        CustomPasswordField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Введите текущий пароль';
                            }
                            return null;
                          },
                        ),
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
                        const Text(
                          'New Password',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        CustomPasswordField(
                          controller: _newPasswordController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Введите новый пароль';
                            }
                            if (value.length < 8) {
                              return 'Минимум 8 символов';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Confirm New Password',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        CustomPasswordField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Введите пароль';
                            }

                            if (value != _newPasswordController.text) {
                              return 'Пароли не совпадают';
                            }

                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              child: PrimaryButton(
                text: 'Change Password',
                width: double.infinity,
                onPressed: _submit,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
