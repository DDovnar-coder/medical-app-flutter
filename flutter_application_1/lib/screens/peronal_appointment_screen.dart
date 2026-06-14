import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/doctors_data.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/custombutton.dart';
import 'package:flutter_application_1/widgets/doctorcardsmall.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

import '../widgets/appbar_doctors.dart';

class AppointmentScreen extends StatefulWidget {
  final Doctor doctor;
  final DateTime time;

  const AppointmentScreen({
    super.key,
    required this.doctor,
    required this.time,
  });

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  bool _isVisible = true;

  void _hideCard(String actionType) {
    setState(() {
      _isVisible = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarDoctorsScreens(
        heading: 'Your Appointment',
        showDoctorsButtons: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DoctorCardSmall(doctor: widget.doctor),
            const SizedBox(height: 35),
            Divider(color: AppColors.mainBlueColor, thickness: 1),
            const SizedBox(height: 16),
            AnimatedOpacity(
              opacity: _isVisible ? 1 : 0,
              duration: Duration(milliseconds: 300),
              child: _isVisible
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 1,
                                horizontal: 15,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.mainBlueColor,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Text(
                                DateFormat('MMMM d, y').format(widget.time),
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              DateFormat('EEE, hh:mm a').format(widget.time),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.mainBlueColor,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 10,
                          children: [
                            CustomButton(
                              icon: SvgPicture.asset(
                                'assets/images/icons/agree.svg',
                              ),
                              width: 26,
                              height: 26,
                              bgColor: AppColors.mainBlueColor,
                              onCallBack: () {},
                              edgeInsets: EdgeInsets.all(8),
                            ),
                            CustomButton(
                              icon: Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 15,
                              ),
                              width: 26,
                              height: 26,
                              bgColor: AppColors.mainBlueColor,
                              onCallBack: () => _hideCard('Удалено'),
                            ),
                          ],
                        ),
                      ],
                    )
                  : SizedBox.shrink(),
            ),
            const SizedBox(height: 30),
            Divider(color: AppColors.mainBlueColor, thickness: 1),
            Padding(
              padding: const EdgeInsetsGeometry.symmetric(
                vertical: 30,
                horizontal: 15,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 10,
                    children: [
                      const Text(
                        'Booking for',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const Text(
                        'Full Name',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const Text(
                        'Age',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const Text(
                        'Gender',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    spacing: 10,
                    children: [
                      const Text(
                        'Another person',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Text(
                        'Jane Doe',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Text(
                        '30',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Text(
                        'Female',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Divider(color: AppColors.mainBlueColor, thickness: 1),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 33),
                  Text(
                    'Problem',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w300),
                  ),
                  const SizedBox(height: 9),
                  Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w300,
                      height: 1.0,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
