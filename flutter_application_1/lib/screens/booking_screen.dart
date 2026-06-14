import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/doctors_data.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/available_time.dart';
import 'package:flutter_application_1/widgets/border_button.dart';
import 'package:flutter_application_1/widgets/custom_age_field.dart';
import 'package:flutter_application_1/widgets/custom_textarea.dart';
import 'package:flutter_application_1/widgets/custon_name_field.dart';
import 'package:flutter_application_1/widgets/day_selector.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../widgets/custombutton.dart';

class BookScreen extends StatefulWidget {
  final Doctor doctor;
  final DateTime selectedDay;

  const BookScreen({
    super.key,
    required this.selectedDay,
    required this.doctor,
  });

  @override
  State<BookScreen> createState() => _BookScreenState();
}

class _BookScreenState extends State<BookScreen> {
  late DateTime _selectedDay;
  String? selectedGender = 'Female';
  final _formKey = GlobalKey<FormState>();
  final List<TimeSlot> slots = [
    TimeSlot(label: '9:00 AM'),
    TimeSlot(label: '9:30 AM'),
    TimeSlot(label: '10:00 AM', isSelected: true),
    TimeSlot(label: '19:30 AM', isBooked: true),
    TimeSlot(label: '11:00 AM'),
    TimeSlot(label: '11:30 AM', isBooked: true),
    TimeSlot(label: '12:00 AM', isBooked: true),
    TimeSlot(label: '12:30 AM', isBooked: true),
    TimeSlot(label: '1:00 PM', isBooked: true),
    TimeSlot(label: '1:30 PM', isBooked: true),
    TimeSlot(label: '2:00 PM'),
    TimeSlot(label: '2:30 PM', isBooked: true),
    TimeSlot(label: '3:00 PM', isBooked: true),
    TimeSlot(label: '3:30 PM', isBooked: true),
    TimeSlot(label: '4:00 PM', isBooked: true),
  ];
  bool isYourselfSelected = true;

  @override
  void initState() {
    super.initState();
    _selectedDay = widget.selectedDay; // синхронизация
  }

  void submit() {
    if (_formKey.currentState!.validate()) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 30),
          child: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(
              Icons.arrow_back_ios,
              color: AppColors.mainBlueColor,
            ),
          ),
        ),
        title: Container(
          padding: const EdgeInsets.fromLTRB(5, 5, 5, 1),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(13),
            color: AppColors.mainBlueColor,
          ),
          child: Text(
            'Dr. Olivia Turner, M.D.',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.white,
              height: 1.0,
            ),
          ),
        ),
        actions: [
          Row(
            spacing: 2,
            children: [
              CustomButton(
                icon: SvgPicture.asset(
                  'assets/images/icons/phone.svg',
                  colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
                width: 21,
                height: 21,
                bgColor: AppColors.mainBlueColor,
                edgeInsets: const EdgeInsets.all(5),
              ),
              CustomButton(
                icon: SvgPicture.asset(
                  'assets/images/icons/video_call.svg',
                  colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
                width: 21,
                height: 21,
                bgColor: AppColors.mainBlueColor,
                edgeInsets: const EdgeInsets.fromLTRB(5, 7, 4, 6),
              ),
              CustomButton(
                icon: SvgPicture.asset('assets/images/icons/two-chats.svg'),
                width: 21,
                height: 21,
                bgColor: AppColors.mainBlueColor,
              ),
              CustomButton(
                icon: SvgPicture.asset('assets/images/icons/quetion.svg'),
                width: 21,
                height: 21,
                bgColor: AppColors.background,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 30),
                child: CustomButton(
                  icon: SvgPicture.asset(
                    'assets/images/icons/favorite-small-fill.svg',
                  ),
                  width: 21,
                  height: 21,
                  bgColor: AppColors.background,
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.fromLTRB(30, 13, 30, 18),
              color: AppColors.background,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Row(
                      children: [
                        const Text(
                          'Month',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.mainBlueColor,
                          ),
                        ),
                        const SizedBox(width: 18),
                        Icon(
                          Icons.keyboard_arrow_down,
                          color: AppColors.mainBlueColor,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  DaySelector(selectedDay: _selectedDay),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 13),
                  const Text(
                    'Available Time',
                    style: TextStyle(
                      color: AppColors.mainBlueColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  GridView.count(
                    crossAxisCount: 5,
                    crossAxisSpacing: 5,
                    mainAxisSpacing: 5,
                    childAspectRatio: 2.2,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    children: slots
                        .map(
                          (slot) => TimeSlotChip(
                            slot: slot,
                            onTap: slot.isSelected
                                ? () => context.pushNamed(
                                    'appointment',
                                    extra: {
                                      'doctor': widget.doctor,
                                      'time': widget.selectedDay,
                                    },
                                  )
                                : () {},
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 20),
                  Divider(color: AppColors.mainBlueColor, thickness: 1),
                  const SizedBox(height: 13),
                  const Text(
                    'Patient Details',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.mainBlueColor,
                    ),
                  ),
                  Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FormField(
                          validator: (value) {
                            if (value == null) return 'Выберите пользователя';
                            return null;
                          },
                          builder: (field) => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  BorderButton(
                                    label: 'Yourself',
                                    isSelected: isYourselfSelected,
                                    onTap: () {
                                      setState(() => isYourselfSelected = true);
                                      field.didChange('Yourself');
                                    },
                                    width: 62,
                                    height: 18,
                                  ),
                                  const SizedBox(width: 2),
                                  BorderButton(
                                    label: 'Another Person',
                                    isSelected: !isYourselfSelected,
                                    onTap: () {
                                      setState(
                                        () => isYourselfSelected = false,
                                      );
                                      field.didChange('Another Person');
                                    },
                                    width: 87,
                                    height: 18,
                                  ),
                                ],
                              ),
                              if (field.hasError)
                                Text(
                                  field.errorText!,
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 12,
                                  ),
                                ),
                              const SizedBox(height: 20),
                              const Text(
                                'Full Name',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                              CustonNameField(
                                hintText: 'Jane Doe',
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Введите имя!';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 13),
                              const Text(
                                'Age',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                              CustomAgeField(
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Введите возраст!';
                                  }
                                  final age = int.tryParse(value);
                                  if (age == null) return 'Только цифры!';
                                  if (age < 0 || age > 120) {
                                    return 'Введите реальный возраст';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 11),
                              Text(
                                'Gender',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                              FormField<String>(
                                validator: (value) {
                                  if (value == null) {
                                    return 'Выберите пол';
                                  }
                                  return null;
                                },
                                builder: (field) => Column(
                                  children: [
                                    Row(
                                      spacing: 8,
                                      children: [
                                        BorderButton(
                                          label: 'Male',
                                          onTap: () {
                                            setState(
                                              () => selectedGender = 'Male',
                                            );
                                            field.didChange('Male');
                                          },
                                          isSelected: selectedGender == 'Male',
                                          width: 62,
                                          height: 18,
                                        ),
                                        BorderButton(
                                          label: 'Female',
                                          width: 62,
                                          height: 18,
                                          onTap: () {
                                            setState(
                                              () => selectedGender = 'Female',
                                            );
                                            field.didChange('Female');
                                          },
                                          isSelected:
                                              selectedGender == 'Female',
                                        ),
                                        BorderButton(
                                          label: 'Other',
                                          onTap: () {
                                            setState(
                                              () => selectedGender = 'Other',
                                            );
                                            field.didChange('Other');
                                          },
                                          isSelected: selectedGender == 'Other',
                                          width: 62,
                                          height: 18,
                                        ),
                                      ],
                                    ),
                                    if (field.hasError)
                                      Text(
                                        field.errorText!,
                                        style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 12,
                                        ),
                                      ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(color: AppColors.mainBlueColor, thickness: 1),
                  const SizedBox(height: 13),
                  Text(
                    'Describe your problem',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w300),
                  ),
                  CustomTextarea(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
