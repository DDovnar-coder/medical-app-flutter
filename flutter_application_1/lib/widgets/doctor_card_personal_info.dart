import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/schedule_button.dart';
import 'package:flutter_svg/svg.dart';

import '../data/doctors_data.dart';
import '../theme/app_colors.dart';
import '../widgets/UtilityButton.dart';

class DoctorCardPersnalInfo extends StatelessWidget {
  final bool showBottomPanelButtons;
  final Doctor doctor;

  const DoctorCardPersnalInfo({
    super.key,
    required this.doctor,
    this.showBottomPanelButtons = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 18, horizontal: 22),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundImage: AssetImage(doctor.imagePath),
                radius: 70,
                backgroundColor: Colors.transparent,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.mainBlueColor,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: AppColors.background,
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset(
                              'assets/images/icons/medal.svg',
                            ),
                          ),
                          SizedBox(width: 6),
                          Text.rich(
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                              height: 0.8,
                            ),
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '15 years\n',
                                  style: TextStyle(
                                    // height: 0.7,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                TextSpan(
                                  text: 'experience',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w300,
                                    // height: 1.0,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 3),
                    Container(
                      padding: const EdgeInsets.only(
                        top: 10,
                        right: 9,
                        bottom: 15,
                        left: 12,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.mainBlueColor,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text.rich(
                        TextSpan(
                          style: TextStyle(
                            fontSize: 12,
                            height: 1.0,
                            fontWeight: FontWeight.w300,
                            color: Colors.white,
                          ),
                          children: [
                            TextSpan(
                              text: 'Focus: ',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            TextSpan(
                              text:
                                  'The impact of hormonal imbalances on skin conditions, specializing in acne, hirsutism, and other skin disorders.',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(
              top: 7,
              right: 21,
              bottom: 6,
              left: 21,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              color: Colors.white,
            ),
            child: Column(
              children: [
                Text(
                  doctor.name,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.mainBlueColor,
                    height: 1.0,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  doctor.specialty,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                    height: 1.0,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              UtilityButton(
                img: 'assets/images/icons/rating-star-stroke.svg',
                imgActive: 'assets/images/icons/rating-star-fill.svg',
                text: doctor.rating,
                width: 42,
                height: 18,
              ),
              const SizedBox(width: 2),
              UtilityButton(
                img: 'assets/images/icons/comments.svg',
                text: doctor.comments,
                width: 42,
                height: 18,
              ),
              const SizedBox(width: 6),
              UtilityButton(
                img: 'assets/images/icons/comments.svg',
                text: 'Mon-Sat / 9:00AM - 5:00PM',
                width: 195,
                height: 18,
              ),
            ],
          ),
          const SizedBox(height: 7),
          if (showBottomPanelButtons)
            Row(
              children: [
                ScheduleButton(doctor: doctor),
                Spacer(),
                Row(
                  spacing: 2,
                  children: [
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
                      img: 'assets/images/icons/rating-star-stroke.svg',
                      width: 21,
                      height: 21,
                    ),
                    UtilityButton(
                      img: 'assets/images/icons/favorite-small-stroke.svg',
                      width: 21,
                      height: 21,
                    ),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }
}
