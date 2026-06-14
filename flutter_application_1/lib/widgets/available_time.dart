import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';

class TimeSlot {
  final String label;
  final bool isSelected;
  final bool isBooked;

  const TimeSlot({
    required this.label,
    this.isSelected = false,
    this.isBooked = false,
  });
}

class TimeSlotChip extends StatelessWidget {
  final TimeSlot slot;
  final VoidCallback onTap;

  const TimeSlotChip({super.key, required this.slot, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: slot.isBooked ? null : onTap,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: slot.isSelected
              ? AppColors.mainBlueColor
              : slot.isBooked
              ? AppColors.background
              : AppColors.bgTextField,
        ),
        child: Text(
          slot.label.toUpperCase(),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w300,
            height: 1.0,
            color: slot.isSelected ? Colors.white : AppColors.opacityBlue,
          ),
        ),
      ),
    );
  }
}
