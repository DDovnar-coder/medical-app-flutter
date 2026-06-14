import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/UtilityButton.dart';

class DoctorCard extends StatelessWidget {
  // final double width;
  // final double height;
  final double paddingX;
  final double paddingY;
  final double? nameFontSize;
  final double? nameSizedBox;
  final double? nameRadius;
  final String name;
  final String specialty;
  final String imagePath;
  final String? rating;
  final String? comments;
  final bool isFavorite;
  final bool showInfoButton;
  final bool showAppointmentButton;
  final VoidCallback? onFavorite;
  final Color? nameBgColor;

  const DoctorCard({
    super.key,
    // required this.width,
    // required this.height,
    required this.paddingX,
    required this.paddingY,
    this.nameFontSize,
    this.nameSizedBox,
    this.nameRadius,
    required this.name,
    required this.specialty,
    required this.imagePath,
    this.rating,
    this.comments,
    this.isFavorite = false,
    this.showInfoButton = false,
    this.showAppointmentButton = false,
    this.onFavorite,
    this.nameBgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: paddingX, horizontal: paddingY),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: nameRadius ?? 30,
            backgroundColor: Colors.transparent,
            backgroundImage: AssetImage(imagePath),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(
                    top: 9,
                    right: 12,
                    bottom: 5,
                    left: 12,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(13),
                    color: nameBgColor ?? Colors.white,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: TextStyle(
                          fontSize: nameFontSize ?? 13,
                          fontWeight: FontWeight.w400,
                          height: 1.0,
                          color: AppColors.mainBlueColor,
                        ),
                      ),
                      if (showInfoButton) SizedBox(height: 9),
                      Text(
                        specialty,
                        style: TextStyle(
                          fontSize: nameFontSize ?? 12,
                          fontWeight: FontWeight.w300,
                          height: 1.0,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: nameSizedBox ?? 5),
                if (!showInfoButton)
                  Row(
                    children: [
                      UtilityButton(
                        img: 'assets/images/icons/rating-star-stroke.svg',
                        imgActive: 'assets/images/icons/rating-star-fill.svg',
                        text: rating,
                        width: 42,
                        height: 18,
                      ),
                      const SizedBox(width: 6),
                      UtilityButton(
                        img: 'assets/images/icons/comments.svg',
                        text: comments,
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
                        imgActive:
                            'assets/images/icons/favorite-small-fill.svg',
                        width: 18,
                        height: 18,
                      ),
                    ],
                  ),
                if (showInfoButton)
                  Row(
                    children: [
                      UtilityButton(
                        img: '',
                        text: 'Info',
                        width: 46,
                        height: 22,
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
                          UtilityButton(img: '', width: 21, height: 21),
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
    );
  }
}
