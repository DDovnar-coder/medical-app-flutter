import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/appbar_blue.dart';
import 'package:flutter_application_1/widgets/primary.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../data/info_payment_data.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  bool _isPressed = false;
  bool _isLoading = false;

  void _onPayNow() async {
    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });

    if (mounted) {
      context.goNamed('payment_succeful');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarDoctorsScreens(heading: 'Payment'),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 40),
            color: AppColors.mainBlueColor,
            child: Center(
              child: const Text(
                '\$ 100.00',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  height: 1.0,
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 25, horizontal: 30),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: AssetImage(
                          'assets/images/logos/doctor-1.jpg',
                        ),
                        radius: 42,
                      ),
                      const SizedBox(width: 14),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Dr. Olivia Turner, M.D.',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: AppColors.mainBlueColor,
                              height: 1.0,
                            ),
                          ),
                          const Text(
                            'Dermato-Endocrinology',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _isPressed = !_isPressed;
                                  });
                                },
                                child: Container(
                                  width: 50,
                                  height: 21,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(13),
                                    color: AppColors.background,
                                  ),
                                  alignment: Alignment.center,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SvgPicture.asset(
                                        _isPressed
                                            ? 'assets/images/icons/rating-star-stroke.svg'
                                            : 'assets/images/icons/rating-star-fill.svg',
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        '5',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w300,
                                          color: AppColors.mainBlueColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 7),
                              GestureDetector(
                                onTap: () {},
                                child: Container(
                                  width: 50,
                                  height: 21,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(13),
                                    color: AppColors.background,
                                  ),
                                  alignment: Alignment.center,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SvgPicture.asset(
                                        'assets/images/icons/comments.svg',
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        '60',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w300,
                                          color: AppColors.mainBlueColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(width: 8),
                      Container(
                        width: 24,
                        height: 24,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.mainBlueColor,
                        ),
                        alignment: Alignment.center,
                        child: SvgPicture.asset(
                          'assets/images/icons/medal.svg',
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Divider(
                    color: AppColors.mainBlueColor,
                    thickness: 1,
                    height: 1,
                  ),
                  BookingDetails(sections: screenData),
                  const SizedBox(height: 25),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Payment Method',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: AppColors.mainBlueColor,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              'Card',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                height: 1.0,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Change',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: AppColors.mainBlueColor,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.mainBlueColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                  SafeArea(
                    child: SizedBox(
                      width: double.infinity,

                      child: PrimaryButton(
                        text: 'Pay now',
                        onPressed: _onPayNow,
                        isLoading: _isLoading,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BookingDetails extends StatelessWidget {
  final List<InfoSectionData> sections;

  const BookingDetails({super.key, required this.sections});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: sections
          .map((section) {
            return [
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 10,
                ),
                child: Column(
                  spacing: 15,
                  children: section.items.map((item) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.mainBlueColor,
                            height: 1.0,
                          ),
                        ),
                        Text(
                          item.value,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            height: 1.0,
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Divider(
                  color: AppColors.mainBlueColor,
                  thickness: 1,
                  height: 1,
                ),
              ),
            ];
          })
          .expand((element) => element)
          .toList(),
    );
  }
}
