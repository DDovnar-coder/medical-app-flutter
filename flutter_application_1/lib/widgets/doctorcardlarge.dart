import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/doctors_data.dart';
import 'package:flutter_application_1/widgets/primary.dart';

import '../theme/app_colors.dart';
import '../widgets/UtilityButton.dart';

class DoctorCardLarge extends StatelessWidget {
  final Doctor doctor;
  final Widget? bottom;
  final bool isShowInfoButtons;
  final double? sizeAvatar;
  final bool isShowRatingButtons;

  const DoctorCardLarge({
    super.key,
    required this.doctor,
    this.bottom,
    this.isShowInfoButtons = true,
    this.sizeAvatar,
    this.isShowRatingButtons = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 12, right: 27, bottom: 12, left: 11),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundImage: AssetImage(doctor.imagePath),
                radius: sizeAvatar ?? 53,
                backgroundColor: Colors.transparent,
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor.name,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: AppColors.mainBlueColor,
                      ),
                    ),
                    Text(
                      doctor.specialty,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w300,
                      ),
                    ),

                    if (isShowRatingButtons)
                      Row(
                        children: [
                          UtilityButton(
                            img: 'assets/images/icons/rating-star-stroke.svg',
                            imgActive:
                                'assets/images/icons/rating-star-fill.svg',
                            text: doctor.rating,
                            width: 42,
                            height: 18,
                          ),
                          const SizedBox(width: 7),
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

                    if (isShowInfoButtons)
                      Row(
                        children: [
                          SizedBox(height: 14),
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
                  ],
                ),
              ),
            ],
          ),
          if (bottom != null) ...[const SizedBox(height: 10), bottom!],
        ],
      ),
    );
  }
}
