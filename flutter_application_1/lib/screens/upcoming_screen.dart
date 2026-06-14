import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/UtilityButton.dart';
import 'package:flutter_application_1/widgets/custombutton.dart';
import 'package:flutter_application_1/widgets/doctorcardlarge.dart';
import 'package:flutter_application_1/widgets/primary.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../data/doctors_data.dart';

class UpcomingScreen extends StatelessWidget {
  final List<Appointment> appointments;

  const UpcomingScreen({super.key, required this.appointments});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: appointments.length,
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: DoctorCardLarge(
            doctor: appointments[index].doctor,
            isShowInfoButtons: false,
            isShowRatingButtons: false,
            sizeAvatar: 30,
            bottom: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: UtilityButton(
                        img: 'assets/images/icons/calendar-unselected.svg',
                        text: DateFormat(
                          'EEEE, d MMMM',
                        ).format(appointments[index].dateTime),
                        height: 18,
                      ),
                    ),
                    SizedBox(width: 7),
                    Expanded(
                      child: UtilityButton(
                        img: 'assets/images/icons/calendar-unselected.svg',
                        text:
                            '${DateFormat('h:mm a').format(appointments[index].dateTime)} - ${DateFormat('h:mm a').format(appointments[index].endTime)}',
                        height: 18,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  spacing: 10,
                  children: [
                    Expanded(
                      child: PrimaryButton(
                        text: 'Details',
                        onPressed: () {},
                        fontSize: 20,
                        height: 27,
                      ),
                    ),
                    CustomButton(
                      icon: SvgPicture.asset(
                        'assets/images/icons/agree.svg',
                        colorFilter: ColorFilter.mode(
                          AppColors.mainBlueColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      width: 27,
                      height: 27,
                      bgColor: Colors.white,
                      onCallBack: () {},
                    ),
                    CustomButton(
                      icon: Icon(
                        Icons.close,
                        color: AppColors.mainBlueColor,
                        size: 19,
                      ),
                      width: 27,
                      height: 27,
                      bgColor: Colors.white,
                      onCallBack: () => context.pushNamed('cancel_appointment'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
      separatorBuilder: (_, __) => const SizedBox(height: 18),
    );
  }
}
