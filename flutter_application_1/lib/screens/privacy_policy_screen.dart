import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/privacy_policy_text_data.dart';
import 'package:flutter_application_1/widgets/appbar_doctors.dart';

import '../theme/app_colors.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> items = paragraphs;

    return SafeArea(
      child: Scaffold(
        appBar: AppbarDoctorsScreens(
          heading: 'Privacy Policy',
          showDoctorsButtons: false,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsetsGeometry.symmetric(
              vertical: 10,
              horizontal: 30,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Last Update: 14/08/2024',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.weakBlueColor,
                  ),
                ),
                const SizedBox(height: 5),
                Text.rich(
                  TextSpan(
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w200,
                      // height: 1.0,
                    ),
                    children: [
                      TextSpan(
                        text:
                            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent pellentesque congue lorem, vel tincidunt tortor placerat a. Proin ac diam quam. Aenean in sagittis magna, ut feugiat diam. Fusce a scelerisque neque, sed accumsan metus.\n',
                      ),
                      TextSpan(
                        text:
                            'Nunc auctor tortor in dolor luctus, quis euismod urna tincidunt. Aenean arcu metus, bibendum at rhoncus at, volutpat ut lacus. Morbi pellentesque malesuada eros semper ultrices. Vestibulum lobortis enim vel neque auctor, a ultrices ex placerat. Mauris ut lacinia justo, sed suscipit tortor. Nam egestas nulla posuere neque tincidunt porta.',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'Terms & Conditions',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: AppColors.mainBlueColor,
                  ),
                ),
                const SizedBox(height: 5),
                ...List.generate(
                  items.length,
                  (index) => _buildPoint(index + 1, items[index]),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPoint(int number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(minWidth: 14.5),
            child: Text('$number.'),
          ),
          SizedBox(width: 2),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w200),
            ),
          ),
        ],
      ),
    );
  }
}
