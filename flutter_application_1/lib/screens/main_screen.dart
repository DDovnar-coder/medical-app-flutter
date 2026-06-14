import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class MainScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainScreen({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: navigationShell,
        bottomNavigationBar: SizedBox(
          height: 74,
          child: Padding(
            padding: const EdgeInsets.only(
              top: 7,
              right: 30,
              bottom: 9,
              left: 30,
            ),

            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                backgroundColor: AppColors.mainBlueColor,
                selectedItemColor: AppColors.selectedColor,
                unselectedItemColor: Colors.white,
                showSelectedLabels: false,
                showUnselectedLabels: false,

                currentIndex: navigationShell.currentIndex,
                onTap: (index) => navigationShell.goBranch(index),
                items: [
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      'assets/images/icons/home-selected.svg',
                      colorFilter: ColorFilter.mode(
                        navigationShell.currentIndex == 0
                            ? AppColors.selectedColor
                            : Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                    label: '',
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      'assets/images/icons/chat-unselected.svg',
                      colorFilter: ColorFilter.mode(
                        navigationShell.currentIndex == 1
                            ? AppColors.selectedColor
                            : Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                    label: '',
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      'assets/images/icons/contacts-unselected.svg',
                      colorFilter: ColorFilter.mode(
                        navigationShell.currentIndex == 2
                            ? AppColors.selectedColor
                            : Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                    label: '',
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      'assets/images/icons/calendar-unselected.svg',
                      colorFilter: ColorFilter.mode(
                        navigationShell.currentIndex == 3
                            ? AppColors.selectedColor
                            : Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                    label: '',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
