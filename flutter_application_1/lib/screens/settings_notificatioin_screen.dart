import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/appbar_doctors.dart';

import '../data/notification_item_data.dart';
import '../widgets/animated_toggle.dart';

class SettingsNotificatioinScreen extends StatefulWidget {
  const SettingsNotificatioinScreen({super.key});

  @override
  State<SettingsNotificatioinScreen> createState() =>
      _SettingsNotificatioinScreenState();
}

class _SettingsNotificatioinScreenState
    extends State<SettingsNotificatioinScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarDoctorsScreens(
        heading: 'Notification setting',
        showDoctorsButtons: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 30),
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemCount: notificationItems.length,
                itemBuilder: (context, index) {
                  final item = notificationItems[index];

                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item.title),

                      AnimatedToggle(
                        value: item.isEnabled,
                        onChanged: (val) =>
                            setState(() => item.isEnabled = val),
                      ),
                    ],
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(height: 30),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
