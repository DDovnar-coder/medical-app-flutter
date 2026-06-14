import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/custombutton.dart';
import 'package:flutter_application_1/widgets/doctor_card_personal_info.dart';
import 'package:flutter_application_1/widgets/schedule_button.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../data/doctors_data.dart';

class Schedule extends StatefulWidget {
  final Doctor doctor;

  const Schedule({super.key, required this.doctor});

  @override
  State<Schedule> createState() => _ScheduleState();
}

class _ScheduleState extends State<Schedule> {
  DateTime? _selectedDay;

  DateTime _focusedDay = DateTime.now();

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
        title: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 2,
          children: [
            ScheduleButton(doctor: widget.doctor),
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
          ],
        ),

        actions: [
          CustomButton(
            icon: SvgPicture.asset('assets/images/icons/quetion.svg'),
            width: 21,
            height: 21,
            bgColor: AppColors.background,
          ),
          const SizedBox(width: 2),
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DoctorCardPersnalInfo(
                    doctor: widget.doctor,
                    showBottomPanelButtons: false,
                  ),
                  const SizedBox(height: 30),
                  Text(
                    'Profile',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.mainBlueColor,
                    ),
                  ),
                  Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w300,
                      height: 1.0,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Container(
              color: AppColors.background,
              padding: EdgeInsets.fromLTRB(30, 20, 30, 16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => setState(
                          () => _focusedDay = DateTime(
                            _focusedDay.year,
                            _focusedDay.month - 1,
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsetsGeometry.all(8.0),
                          child: Icon(
                            Icons.chevron_left,
                            color: AppColors.mainBlueColor,
                          ),
                        ),
                      ),
                      Text(
                        DateFormat.MMMM().format(_focusedDay).toUpperCase(),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.mainBlueColor,
                        ),
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => setState(
                          () => _focusedDay = DateTime(
                            _focusedDay.year,
                            _focusedDay.month + 1,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.chevron_right,
                            color: AppColors.mainBlueColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: ['SUN', 'MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT']
                        .map(
                          (day) => Container(
                            width: 37,
                            height: 17,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              color: AppColors.mainBlueColor,
                            ),
                            child: Text(
                              day,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: TableCalendar(
                      focusedDay: _focusedDay,
                      firstDay: DateTime.utc(2015, 01, 01),
                      lastDay: DateTime.utc(2028, 01, 01),
                      locale: 'en_US',
                      headerVisible: false,

                      selectedDayPredicate: (day) {
                        return isSameDay(_selectedDay, day);
                      },

                      onDaySelected: (selectedDay, focusedDay) {
                        setState(() {
                          _selectedDay = selectedDay;
                          _focusedDay = focusedDay;
                        });
                        context.pushNamed(
                          'book',
                          extra: {
                            'doctor': widget.doctor,
                            'selectedDay': selectedDay,
                          },
                        );
                      },

                      calendarBuilders: CalendarBuilders(
                        dowBuilder: (context, day) {
                          final dayName = DateFormat.E('en_US').format(day);

                          return Container(
                            margin: EdgeInsets.only(right: 8),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              color: AppColors.mainBlueColor,
                            ),
                            child: Text(
                              dayName.toUpperCase(),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                                color: Colors.white,
                              ),
                            ),
                          );
                        },
                      ),
                      daysOfWeekVisible: false,
                      calendarStyle: CalendarStyle(
                        outsideDaysVisible: false,

                        selectedDecoration: BoxDecoration(
                          color: AppColors.mainBlueColor,
                          shape: BoxShape.circle,
                        ),
                        selectedTextStyle: TextStyle(color: Colors.white),
                        todayDecoration: BoxDecoration(
                          color: AppColors.mainBlueColor.withValues(alpha: 0.5),
                          shape: BoxShape.circle,
                        ),
                        todayTextStyle: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
