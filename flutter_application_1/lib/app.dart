import 'package:flutter/material.dart';
import 'package:flutter_application_1/router/go_router.dart';
import 'package:flutter_application_1/theme/app_colors.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.mainBlueColor),
        useMaterial3: true,
        fontFamily: 'LeagueSpartan',
      ),
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
    );
  }
}
