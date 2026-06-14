import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class DaySelector extends StatefulWidget {
  final DateTime selectedDay;
  final ValueChanged<DateTime>? onDayChanged;

  const DaySelector({super.key, required this.selectedDay, this.onDayChanged});

  @override
  State<DaySelector> createState() => _DaySelectorState();
}

class _DaySelectorState extends State<DaySelector> {
  late DateTime _selectedDay;
  late List<DateTime> _days;

  @override
  void initState() {
    super.initState();
    _selectedDay = widget.selectedDay;
    _days = _buildDays(_selectedDay);
  }

  List<DateTime> _buildDays(DateTime center) {
    return List.generate(6, (i) => center.subtract(Duration(days: 2 - i)));
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 68,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _days.length,
        itemBuilder: (context, index) {
          final day = _days[index];
          final isSelected = isSameDay(day, _selectedDay);

          return GestureDetector(
            onTap: () => setState(() {
              _selectedDay = day;
              _days = _buildDays(day);
            }),
            child: DayItem(
              day: day.day.toString(),
              name: DateFormat.E('en_US').format(day).toUpperCase(),
              isSelected: isSelected,
            ),
          );
        },
      ),
    );
  }
}

class DayItem extends StatelessWidget {
  final String day;
  final String name;
  final bool isSelected;

  const DayItem({
    super.key,
    required this.day,
    required this.name,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.only(top: 17, bottom: 12),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.mainBlueColor : Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            day,
            style: TextStyle(
              fontSize: 24,
              height: 1.0,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),
          Text(
            name,
            style: TextStyle(
              fontSize: 12,
              height: 1.0,
              fontWeight: FontWeight.w300,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
