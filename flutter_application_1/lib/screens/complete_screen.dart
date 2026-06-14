import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/doctorcardlarge.dart';
import 'package:flutter_application_1/widgets/primary.dart';
import 'package:go_router/go_router.dart';

import '../data/doctors_data.dart';

class CompleteScreen extends StatelessWidget {
  final List<Appointment> appointments;

  const CompleteScreen({super.key, required this.appointments});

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
            isShowRatingButtons: true,
            sizeAvatar: 30,
            bottom: Row(
              children: [
                Expanded(
                  child: PrimaryButton(
                    text: 'Re-book',
                    onPressed: () {},
                    fontSize: 20,
                    color: Colors.white,
                    colorText: AppColors.mainBlueColor,
                    // width: 116,
                    height: 27,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: PrimaryButton(
                    text: 'Add Review',
                    onPressed: () => context.pushNamed(
                      'reveiw_screen',
                      extra: doctors[index],
                    ),
                    fontSize: 20,
                    height: 27,
                  ),
                ),
              ],
            ),
          ),
        );
      },
      separatorBuilder: (_, __) => const SizedBox(height: 25),
    );
  }
}
