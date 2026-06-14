import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../data/doctors_data.dart';
import '../theme/app_colors.dart';
import '../widgets/UtilityButton.dart';

class DoctorCardHeader extends StatefulWidget {
  final Doctor doctor;
  final String name;
  final String specialty;
  final String imagePath;
  final double radius;
  final Color? color;
  final Widget? bottom;
  final bool showProfessionalStatus;
  final bool showRating;
  final bool showFavoriteProfessional;

  const DoctorCardHeader({
    super.key,
    required this.doctor,
    required this.name,
    required this.specialty,
    required this.imagePath,
    this.radius = 30,
    this.color,
    this.bottom,
    this.showProfessionalStatus = false,
    this.showRating = false,
    this.showFavoriteProfessional = false,
  });

  @override
  State<DoctorCardHeader> createState() => _DoctorCardHeaderState();
}

class _DoctorCardHeaderState extends State<DoctorCardHeader> {
  bool isLike = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: widget.radius,
          backgroundImage: AssetImage(widget.imagePath),
          backgroundColor: Colors.transparent,
        ),
        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.showProfessionalStatus) ...[
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 18,
                      height: 18,
                      padding: EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: AppColors.mainBlueColor,
                        shape: BoxShape.circle,
                      ),
                      child: SvgPicture.asset(
                        'assets/images/icons/medal.svg',
                        width: 6,
                        height: 8,
                        colorFilter: ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    const SizedBox(width: 3),
                    Text(
                      'Professional Doctor',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.mainBlueColor,
                      ),
                    ),
                    if (widget.showRating) ...[
                      Spacer(),
                      UtilityButton(
                        img: 'assets/images/icons/rating-star-stroke.svg',
                        imgActive: 'assets/images/icons/rating-star-fill.svg',
                        text: widget.doctor.rating,
                        width: 42,
                        height: 18,
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 3),
              ],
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
                  color: widget.color ?? Colors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.name,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: AppColors.mainBlueColor,
                            height: 1.0,
                          ),
                        ),
                        Text(
                          widget.specialty,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                            height: 1.0,
                          ),
                        ),
                      ],
                    ),
                    if (widget.showFavoriteProfessional)
                      GestureDetector(
                        onTap: () => setState(() => isLike = !isLike),
                        child: SvgPicture.asset(
                          isLike
                              ? 'assets/images/icons/favorite-small-fill.svg'
                              : 'assets/images/icons/favorite-small-stroke.svg',
                          width: 18,
                          height: 16,
                        ),
                      ),
                  ],
                ),
              ),
              if (widget.bottom != null) ...[
                const SizedBox(height: 3),
                widget.bottom!,
              ],
            ],
          ),
        ),
      ],
    );
  }
}
