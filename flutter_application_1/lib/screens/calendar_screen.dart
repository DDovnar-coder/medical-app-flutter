import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/cancelled_screen.dart';
import 'package:flutter_application_1/screens/complete_screen.dart';
import 'package:flutter_application_1/screens/upcoming_screen.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/appbar_doctors.dart';
import 'package:go_router/go_router.dart';

import '../data/doctors_data.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  int _selectedIndex = 0;
  final List<String> _tabs = ['Complete', 'Upcoming', 'Cancelled'];

  // List<Appointment> get _filterAppointments {
  //   final statues = [
  //     AppointmentStatus.complete,
  //     AppointmentStatus.upcoming,
  //     AppointmentStatus.cancelled,
  //   ];

  //   return appointments;
  //   // .where((a) => a.status == statues[_selectedIndex])
  //   // .toList();
  // }

  List<Appointment> get _filterAppointments => appointments;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarDoctorsScreens(
        heading: 'All Appointment',
        showProfileButton: false,
        showDoctorsButtons: false,
        onBackTap: () => StatefulNavigationShell.of(context).goBranch(0),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsetsGeometry.symmetric(horizontal: 30),
            child: Row(
              children: List.generate(_tabs.length, (index) {
                final isSelected = _selectedIndex == index;
                return Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => setState(() {
                      _selectedIndex = index;
                    }),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 6,
                        horizontal: 13,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.mainBlueColor
                            : AppColors.background,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        _tabs[index],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          height: 1.0,
                          color: isSelected
                              ? Colors.white
                              : AppColors.mainBlueColor,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 35),
          Expanded(
            child: IndexedStack(
              index: _selectedIndex,
              children: [
                CompleteScreen(appointments: _filterAppointments),
                UpcomingScreen(appointments: _filterAppointments),
                CancelledScreen(appointments: _filterAppointments),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
