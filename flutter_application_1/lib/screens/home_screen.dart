import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/doctors_data.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/UtilityButton.dart';
import 'package:flutter_application_1/widgets/day_selector.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '/widgets/custombutton.dart';
// import '../widgets/doctorcard.dart';
import '../widgets/doctorcardsmall.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 13,
                  horizontal: 30,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 30,
                          backgroundImage: AssetImage(
                            'assets/images/others/user-avatar.jpg',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Hi, WelcomeBack',
                              style: TextStyle(
                                color: AppColors.mainBlueColor,
                                fontWeight: FontWeight.w300,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 1),
                            const Text(
                              'John Doe',
                              style: TextStyle(
                                color: AppColors.colorTextBlack,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Stack(
                          children: [
                            CustomButton(
                              icon: SvgPicture.asset(
                                'assets/images/icons/notification.svg',
                                width: 17,
                                height: 17,
                              ),
                              width: 27,
                              height: 27,
                            ),

                            Positioned(
                              top: 7,
                              right: 7,
                              child: Container(
                                width: 5,
                                height: 5,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.mainBlueColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 4),
                        CustomButton(
                          icon: SvgPicture.asset(
                            'assets/images/icons/setting.svg',
                          ),
                          width: 27,
                          height: 27,
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () => context.push('/home/doctors_info'),
                          child: Column(
                            children: [
                              SvgPicture.asset(
                                'assets/images/icons/doctor.svg',
                                width: 15,
                                height: 18,
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Doctors',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w300,
                                  color: AppColors.mainBlueColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 14),
                        GestureDetector(
                          onTap: () {},
                          child: Column(
                            children: [
                              SvgPicture.asset(
                                'assets/images/icons/favorite.svg',
                                width: 17,
                                height: 15,
                              ),
                              const SizedBox(height: 7),
                              const Text(
                                'Favorite',
                                style: TextStyle(
                                  fontSize: 12,
                                  // height: 1.0,
                                  fontWeight: FontWeight.w300,
                                  color: AppColors.mainBlueColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Spacer(),
                        SizedBox(
                          width: 190,
                          height: 33,
                          child: TextField(
                            cursorColor: AppColors.opacityBlue,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: AppColors.background,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(23),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 0,
                                horizontal: 5,
                              ),
                              prefixIconConstraints: const BoxConstraints(
                                minWidth: 0,
                                minHeight: 0,
                              ),
                              prefixIcon: Container(
                                margin: const EdgeInsets.all(4),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                  horizontal: 6,
                                ),
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: SvgPicture.asset(
                                  'assets/images/icons/filter.svg',
                                  width: 14,
                                  height: 9,
                                ),
                              ),
                              suffixIconConstraints: const BoxConstraints(
                                minWidth: 0,
                                minHeight: 0,
                              ),
                              suffixIcon: Padding(
                                padding: const EdgeInsets.all(8),
                                child: SvgPicture.asset(
                                  'assets/images/icons/search.svg',
                                  width: 15,
                                  height: 18,
                                ),
                              ),
                            ),
                            style: TextStyle(
                              color: AppColors.opacityBlue,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 16, horizontal: 30),
                    width: double.infinity,
                    color: AppColors.background,
                    child: Column(
                      children: [
                        DaySelector(selectedDay: DateTime.now()),
                        SizedBox(height: 9),
                        Container(
                          width: 330,
                          height: 123,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                top: 11,
                                right: 21,
                                child: Text(
                                  '11 Wednesday - Today',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.mainBlueColor,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 20,
                                  right: 20,
                                  bottom: 13,
                                  left: 20,
                                ),
                                child: Row(
                                  children: [
                                    Column(
                                      spacing: 11,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          '9 AM',
                                          style: TextStyle(
                                            fontSize: 12,
                                            height: 1.0,
                                            fontWeight: FontWeight.w300,
                                            color: AppColors.mainBlueColor,
                                          ),
                                        ),
                                        const Text(
                                          '10 AM',
                                          style: TextStyle(
                                            fontSize: 12,
                                            height: 1.0,
                                            fontWeight: FontWeight.w300,
                                            color: AppColors.mainBlueColor,
                                          ),
                                        ),
                                        const Text(
                                          '11 AM',
                                          style: TextStyle(
                                            fontSize: 12,
                                            height: 1.0,
                                            fontWeight: FontWeight.w300,
                                            color: AppColors.mainBlueColor,
                                          ),
                                        ),
                                        const Text(
                                          '12 AM',
                                          style: TextStyle(
                                            fontSize: 12,
                                            height: 1.0,
                                            fontWeight: FontWeight.w300,
                                            color: AppColors.mainBlueColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(width: 5),
                                    Column(
                                      children: [
                                        const SizedBox(height: 7),
                                        DottedLine(
                                          dashColor: AppColors.mainBlueColor,
                                          lineLength: 250,
                                          dashGapLength: 1.5,
                                          dashLength: 2,
                                        ),
                                        const SizedBox(height: 10),
                                        Container(
                                          width: 230,
                                          height: 54,
                                          padding: const EdgeInsets.only(
                                            top: 9,
                                            right: 8,
                                            bottom: 4,
                                            left: 14,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.background,
                                            borderRadius: BorderRadius.circular(
                                              13,
                                            ),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  const Text(
                                                    'Dr. Olivia Turner, M.D.',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      height: 1.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: AppColors
                                                          .mainBlueColor,
                                                    ),
                                                  ),
                                                  const Spacer(),
                                                  UtilityButton(
                                                    img:
                                                        'assets/images/icons/check.svg',
                                                  ),
                                                  const SizedBox(width: 4),
                                                  UtilityButton(
                                                    img:
                                                        'assets/images/icons/x.svg',
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 3),
                                              const SizedBox(
                                                width: 180,
                                                child: Text(
                                                  'Treatment and prevention of skin and photodermatitis.',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    height: 0.8,
                                                    fontWeight: FontWeight.w300,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        DottedLine(
                                          dashColor: AppColors.mainBlueColor,
                                          lineLength: 250,
                                          dashGapLength: 1.5,
                                          dashLength: 2,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.only(
                top: 15,
                right: 30,
                bottom: 0,
                left: 30,
              ),
              sliver: SliverList.builder(
                itemCount: doctors.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: DoctorCardSmall(
                      doctor: Doctor(
                        name: doctors[index].name,
                        specialty: doctors[index].specialty,
                        imagePath: doctors[index].imagePath,
                        comments: doctors[index].comments,
                        rating: doctors[index].rating,
                      ),
                    ),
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
