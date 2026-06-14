import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/doctors_data.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/UtilityButton.dart';
import 'package:flutter_application_1/widgets/appbar_doctors.dart';
import 'package:flutter_application_1/widgets/custom_textarea.dart';
import 'package:flutter_application_1/widgets/primary.dart';
import 'package:flutter_application_1/widgets/star_rating.dart';

class ReveiwScreen extends StatelessWidget {
  final Doctor doctor;

  const ReveiwScreen({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarDoctorsScreens(
        heading: 'Review',
        showDoctorsButtons: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              const Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                  height: 1.0,
                ),
              ),
              const SizedBox(height: 25),
              CircleAvatar(
                backgroundImage: AssetImage(doctor.imagePath),
                radius: 70,
              ),
              const SizedBox(height: 25),
              Text(
                doctor.name,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: AppColors.mainBlueColor,
                  height: 1.0,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                doctor.specialty,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w300,
                  height: 1.0,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  UtilityButton(
                    img: 'assets/images/icons/favorite-small-stroke.svg',
                    imgActive: 'assets/images/icons/favorite-small-fill.svg',
                    width: 21,
                    height: 21,
                  ),
                  const SizedBox(width: 4),
                  StarRating(maxStars: 5, initialRating: 4),
                ],
              ),
              const SizedBox(height: 16),
              CustomTextarea(
                hintText: 'Enter your comment here...',
                colorBg: AppColors.bgTextField,
                colorText: AppColors.mainBlueColor,
                colorBorder: Colors.transparent,
              ),
              const SizedBox(height: 66),
              PrimaryButton(
                text: 'Add Review',
                onPressed: () {},
                width: 300,
                height: 48,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
