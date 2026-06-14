import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/appbar_doctors.dart';
import 'package:flutter_application_1/widgets/custon_name_field.dart';
import 'package:flutter_application_1/widgets/primary.dart';
import 'package:flutter_application_1/widgets/user_profile_header.dart';

import '../widgets/customemailfield.dart';
import '../widgets/customphonenumberfield.dart';
import '../widgets/dateinputfield.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarDoctorsScreens(
        heading: 'Profile',
        showDoctorsButtons: false,
        showProfileButton: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UserProfileHeader(),
              const SizedBox(height: 50),
              const Text(
                'Full Name',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 12),
              CustonNameField(hintText: 'John Doe'),
              const SizedBox(height: 30),
              const Text(
                'Phone number',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 12),
              PhoneInputExample(hintText: '+123 456 7890'),
              const SizedBox(height: 30),
              const Text(
                'Email',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              CustomEmailField(hintText: 'johndoe@example.com'),
              const SizedBox(height: 30),
              const Text(
                'Date of birth',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 12),
              DateInputField(),
              const SizedBox(height: 60),
              Center(
                child: PrimaryButton(text: 'Update Profile', onPressed: () {}),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
