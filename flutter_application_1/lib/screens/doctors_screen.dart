import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/doctors_data.dart';
import 'package:flutter_application_1/widgets/doctorcardlarge.dart';
import 'package:flutter_application_1/widgets/filter_bar.dart';
import 'package:go_router/go_router.dart';

import '../widgets/appbar_doctors.dart';

class DoctrosScreen extends StatelessWidget {
  final VoidCallback? onBackTap;
  // final Doctor? doctor;

  const DoctrosScreen({super.key, this.onBackTap});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarDoctorsScreens(heading: 'Doctors'),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 30),
        child: Column(
          children: [
            FilterBar(),
            const SizedBox(height: 13),
            Expanded(
              child: ListView.separated(
                itemCount: doctors.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => context.pushNamed(
                      'personal_info',
                      extra: doctors[index],
                    ),
                    child: DoctorCardLarge(
                      doctor: Doctor(
                        name: doctors[index].name,
                        specialty: doctors[index].specialty,
                        imagePath: doctors[index].imagePath,
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) =>
                    Padding(padding: const EdgeInsets.only(bottom: 15)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
