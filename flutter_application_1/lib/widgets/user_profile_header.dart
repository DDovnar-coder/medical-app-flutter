import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../theme/app_colors.dart';

class UserProfileHeader extends StatelessWidget {
  final bool isName;

  const UserProfileHeader({super.key, this.isName = false});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                backgroundColor: Colors.transparent,
                backgroundImage: AssetImage(
                  'assets/images/others/user-avatar.jpg',
                ),
                radius: 53,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: () {},
                  child: Container(
                    width: 28,
                    height: 28,
                    padding: const EdgeInsets.symmetric(
                      vertical: 5,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.mainBlueColor,
                    ),
                    child: SvgPicture.asset('assets/images/icons/pencil.svg'),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (isName)
            Text(
              'John Doe',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                height: 1.0,
              ),
            ),
        ],
      ),
    );
  }
}
