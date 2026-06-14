import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/filter_bar.dart';

import '../data/doctors_data.dart';
import '../widgets/appbar_doctors.dart';
import '../widgets/doctorcardlarge.dart';

class DoctorsMale extends StatelessWidget {
  const DoctorsMale({super.key});

  @override
  Widget build(BuildContext context) {
    final maleDoctors = doctors.where((doc) => doc.male == true).toList();

    return Scaffold(
      appBar: AppbarDoctorsScreens(heading: 'Male'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            FilterBar(initialMaleActive: true),
            const SizedBox(height: 13),
            Expanded(
              child: ListView.separated(
                itemCount: maleDoctors.length,
                itemBuilder: (context, index) {
                  final item = maleDoctors[index];
                  return DoctorCardLarge(
                    doctor: Doctor(
                      name: item.name,
                      specialty: item.specialty,
                      imagePath: item.imagePath,
                    ),
                  );
                },
                separatorBuilder: (context, index) => SizedBox(height: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
