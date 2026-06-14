import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/doctorcardlarge.dart';

import '../data/doctors_data.dart';
import '../widgets/appbar_doctors.dart';
import '../widgets/filter_bar.dart';

class DoctorsFemale extends StatelessWidget {
  const DoctorsFemale({super.key});

  @override
  Widget build(BuildContext context) {
    final femaleDoctors = doctors.where((doc) => doc.female == true).toList();
    return Scaffold(
      appBar: AppbarDoctorsScreens(heading: 'Female'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            FilterBar(initialFemaleActive: true),
            const SizedBox(height: 13),
            Expanded(
              child: ListView.separated(
                itemCount: femaleDoctors.length,
                itemBuilder: (context, index) {
                  final item = femaleDoctors[index];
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
