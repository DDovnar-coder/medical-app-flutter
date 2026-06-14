import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/appbar_doctors.dart';
import 'package:flutter_application_1/widgets/doctorcardheader.dart';

import '../data/doctors_data.dart';
import '../theme/app_colors.dart';
import '../widgets/UtilityButton.dart';
import '../widgets/filter_bar.dart';
import '../widgets/primary.dart';

class DoctorsRatingScreen extends StatelessWidget {
  const DoctorsRatingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarDoctorsScreens(heading: 'Rating'),
      body: Padding(
        padding: const EdgeInsetsGeometry.symmetric(
          vertical: 10,
          horizontal: 30,
        ),
        child: Column(
          children: [
            FilterBar(initialStarActive: true),
            const SizedBox(height: 13),
            Expanded(
              child: ListView.separated(
                itemCount: doctors.length,
                itemBuilder: (context, index) {
                  return Container(
                    padding: const EdgeInsets.only(
                      top: 9,
                      right: 9,
                      bottom: 6,
                      left: 7,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: AppColors.background,
                    ),
                    child: DoctorCardHeader(
                      doctor: doctors[index],
                      name: doctors[index].name,
                      specialty: doctors[index].specialty,
                      imagePath: doctors[index].imagePath,
                      showProfessionalStatus: true,
                      showRating: true,
                      bottom: Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: Row(
                          children: [
                            PrimaryButton(
                              text: 'Info',
                              onPressed: () {},
                              width: 46,
                              height: 22,
                              fontSize: 15,
                            ),
                            Spacer(),
                            Row(
                              spacing: 2,
                              children: [
                                UtilityButton(
                                  img: 'assets/images/icons/calendar.svg',
                                  width: 21,
                                  height: 21,
                                ),
                                UtilityButton(
                                  img: 'assets/images/icons/stick.svg',
                                  width: 21,
                                  height: 21,
                                ),
                                UtilityButton(
                                  img: 'assets/images/icons/quetion.svg',
                                  width: 21,
                                  height: 21,
                                ),
                                UtilityButton(
                                  img:
                                      'assets/images/icons/favorite-small-stroke.svg',
                                  imgActive:
                                      'assets/images/icons/favorite-small-fill.svg',
                                  width: 21,
                                  height: 21,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsetsGeometry.only(bottom: 17),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
