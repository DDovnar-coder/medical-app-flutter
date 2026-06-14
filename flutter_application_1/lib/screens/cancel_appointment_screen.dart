import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/appbar_doctors.dart';
import 'package:flutter_application_1/widgets/custom_textarea.dart';
import 'package:flutter_application_1/widgets/primary.dart';
import 'package:flutter_application_1/widgets/radio_box.dart';

class CancelAppointmentScreen extends StatefulWidget {
  const CancelAppointmentScreen({super.key});

  @override
  State<CancelAppointmentScreen> createState() =>
      _CancelAppointmentScreenState();
}

class _CancelAppointmentScreenState extends State<CancelAppointmentScreen> {
  int selected = 0;

  @override
  Widget build(BuildContext context) {
    final List<String> textRadioBox = [
      'Rescheduling',
      'Weather Conditions',
      'Unexpected Work',
      'Others',
    ];
    return Scaffold(
      appBar: AppbarDoctorsScreens(
        heading: 'Cancel Appointment',
        showDoctorsButtons: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                  height: 1.0,
                ),
              ),
              const SizedBox(height: 40),
              Column(
                spacing: 12,
                  children: List.generate(
                    4,
                    (i) => GestureDetector(
                      onTap: () => setState(() => selected = i),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: selected == i
                              ? AppColors.background
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(32),
                        ),
                        child: Row(
                          children: [
                            RadioBox(
                              isSelected: selected == i,
                              onTap: () => setState(() => selected = i),
                              size: 20,
                              color: AppColors.mainBlueColor,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              textRadioBox[i],
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                  color: AppColors.opacityBlue,
                  height: 1.0,
                ),
              ),
              const SizedBox(height: 12),
              CustomTextarea(
                hintText: 'enter your reason here...',
                colorText: AppColors.mainBlueColor,
                colorBorder: Colors.transparent,
                colorBg: AppColors.bgTextField,
              ),
              const SizedBox(height: 70),
              Center(
                child: PrimaryButton(
                  text: 'Cancel Appointment',
                  onPressed: () {},
                  width: 300,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
