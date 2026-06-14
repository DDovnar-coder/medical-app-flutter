import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/doctors_data.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/appbar_doctors.dart';
import 'package:flutter_application_1/widgets/doctorcardheader.dart';
import 'package:flutter_application_1/widgets/filter_bar.dart';
import 'package:flutter_application_1/widgets/primary.dart';
import 'package:flutter_application_1/widgets/secondary.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../data/title_specialization_data.dart';

class DoctorsFavoriteScreen extends StatefulWidget {
  const DoctorsFavoriteScreen({super.key});

  @override
  State<DoctorsFavoriteScreen> createState() => _DoctorsFavoriteScreenState();
}

class _DoctorsFavoriteScreenState extends State<DoctorsFavoriteScreen> {
  int? _expandedIndex = 0;
  bool _isDoctorsTab = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarDoctorsScreens(heading: 'Favorite'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            FilterBar(initialFavoriteActive: true),
            const SizedBox(height: 35),

            if (_isDoctorsTab) ...[
              Row(
                children: [
                  PrimaryButton(
                    text: 'Doctors',
                    width: 160,
                    height: 40,
                    fontSize: 20,
                    onPressed: () {},
                  ), // надо будет поставить колбэк
                  const SizedBox(width: 12),
                  SecondaryButton(
                    text: 'Services',
                    width: 160,
                    height: 40,
                    fontSize: 20,
                    onPressed: () => setState(() => _isDoctorsTab = false),
                  ),
                ],
              ),
            ] else ...[
              Row(
                children: [
                  SecondaryButton(
                    text: 'Doctors',
                    width: 160,
                    height: 40,
                    fontSize: 20,
                    onPressed: () => setState(() => _isDoctorsTab = true),
                  ),
                  const SizedBox(width: 12),
                  PrimaryButton(
                    text: 'Services',
                    width: 160,
                    height: 40,
                    fontSize: 20,
                    onPressed: () {},
                  ),
                ],
              ),
            ],

            const SizedBox(height: 12),
            Expanded(
              child: _isDoctorsTab
                  ? _buildDoctorsList()
                  : ListView.separated(
                      itemCount: titleSpecialization.length,
                      itemBuilder: (context, index) {
                        final item = titleSpecialization[index];
                        return _buildServicesList(item['title'] ?? '', index);
                      },
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 23),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDoctorsList() {
    return ListView.separated(
      itemCount: doctors.length,
      itemBuilder: (context, index) {
        final doctor = doctors[index];
        return Container(
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 10),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(18),
          ),
          child: DoctorCardHeader(
            doctor: doctor,
            name: doctor.name,
            specialty: doctor.specialty,
            imagePath: doctor.imagePath,
            radius: 34,
            showProfessionalStatus: true,
            showFavoriteProfessional: true,
            bottom: Padding(
              padding: const EdgeInsets.only(top: 3),
              child: PrimaryButton(
                text: 'Make Appointment',
                onPressed: () {},
                height: 20,
                width: double.infinity,
                fontSize: 12,
              ),
            ),
          ),
        );
      },
      separatorBuilder: (context, index) {
        return SizedBox(height: 17);
      },
    );
  }

  Widget _buildServicesList(String titleSpecialization, int index) {
    final isExpanded = _expandedIndex == index;

    return Column(
      children: [
        GestureDetector(
          onTap: () => setState(() {
            _expandedIndex = isExpanded ? null : index;
          }),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
            decoration: BoxDecoration(
              color: AppColors.mainBlueColor,
              borderRadius: BorderRadius.circular(21),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  'assets/images/icons/favorite_active_white.svg',
                  width: 16,
                  height: 14,
                ),
                const SizedBox(width: 6),
                Text(
                  titleSpecialization,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Spacer(),
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: Icon(
                    _expandedIndex == index
                        ? Icons.expand_less
                        : Icons.expand_more,
                    color: AppColors.mainBlueColor,
                  ),
                ),
              ],
            ),
          ),
        ),

        AnimatedCrossFade(
          firstChild: Container(),
          secondChild: Padding(
            padding: const EdgeInsets.only(top: 13),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 15,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent pellentesque congue lorem, vel tincidunt tortor placerat a. Proin ac diam quam. Aenean in sagittis magna, ut feugiat diam.',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w200,
                      height: 1.0,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 7),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {},
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.background,
                    ),
                    child: Text(
                      'looking doctors',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: AppColors.mainBlueColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          crossFadeState: _expandedIndex == index
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          duration: Duration(milliseconds: 300),
        ),
      ],
    );
  }
}
