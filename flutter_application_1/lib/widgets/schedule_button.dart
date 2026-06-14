import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/doctors_data.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_colors.dart';

class ScheduleButton extends StatelessWidget {
  final Doctor doctor;

  const ScheduleButton({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pushNamed('schedule', extra: doctor),
      child: Container(
        width: 82,
        height: 21,
        decoration: BoxDecoration(
          color: AppColors.mainBlueColor,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/images/icons/calendar-unselected.svg',
              width: 10,
              height: 11,
            ),
            const SizedBox(width: 7),
            const Text(
              'Schedule',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w300,
                color: Colors.white,
                height: 1.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
