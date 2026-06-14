import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/doctors_data.dart';

import '../theme/app_colors.dart';
import '../widgets/UtilityButton.dart';
import '../widgets/doctorcardheader.dart';

class DoctorCardSmall extends StatelessWidget {
  final Doctor doctor;

  const DoctorCardSmall({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Column(
        children: [
          DoctorCardHeader(
            doctor: doctor,
            name: doctor.name,
            specialty: doctor.specialty,
            imagePath: doctor.imagePath,
            bottom: Row(
              children: [
                UtilityButton(
                  img: 'assets/images/icons/rating-star-stroke.svg',
                  imgActive: 'assets/images/icons/rating-star-fill.svg',
                  text: doctor.rating,
                  width: 42,
                  height: 18,
                ),
                const SizedBox(width: 6),
                UtilityButton(
                  img: 'assets/images/icons/comments.svg',
                  text: doctor.comments,
                  width: 42,
                  height: 18,
                ),
                const Spacer(),
                UtilityButton(
                  img: 'assets/images/icons/quetion.svg',
                  width: 18,
                  height: 18,
                ),
                const SizedBox(width: 4),
                UtilityButton(
                  img: 'assets/images/icons/favorite-small-stroke.svg',
                  imgActive: 'assets/images/icons/favorite-small-fill.svg',
                  width: 18,
                  height: 18,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
