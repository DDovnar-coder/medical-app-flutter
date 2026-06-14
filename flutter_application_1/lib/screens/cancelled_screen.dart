import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/doctorcardlarge.dart';
import 'package:flutter_application_1/widgets/primary.dart';
import 'package:go_router/go_router.dart';

import '../data/doctors_data.dart';

class CancelledScreen extends StatelessWidget {
  final List<Appointment> appointments;

  const CancelledScreen({super.key, required this.appointments});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: appointments.length,
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: DoctorCardLarge(
            doctor: appointments[index].doctor,
            isShowInfoButtons: false,
            isShowRatingButtons: false,
            sizeAvatar: 30,
            bottom: SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                text: 'Add Review',
                onPressed: () => context.pushNamed(
                  'reveiw_screen',
                  extra: appointments[index].doctor,
                ),
                fontSize: 20,
                height: 30,
              ),
            ),
          ),
        );
      },
      separatorBuilder: (_, __) => const SizedBox(height: 18),
    );
  }
}
