import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../data/doctors_data.dart';
import '../theme/app_colors.dart';
import '../widgets/UtilityButton.dart';
import '../widgets/custombutton.dart';

class FilterBar extends StatefulWidget {
  final Doctor? doctor;
  final ValueChanged<bool>? onStarChanged; // сообщаем родителю
  final ValueChanged<bool>? onFavoriteChanged;
  final bool initialStarActive;
  final bool initialFavoriteActive;
  final bool initialFemaleActive;
  final bool initialMaleActive;

  const FilterBar({
    super.key,
    this.doctor,
    this.onStarChanged,
    this.onFavoriteChanged,
    this.initialStarActive = false,
    this.initialFavoriteActive = false,
    this.initialFemaleActive = false,
    this.initialMaleActive = false,
  });

  @override
  State<FilterBar> createState() => _FilterBarState();
}

class _FilterBarState extends State<FilterBar> {
  bool isStarActive = false;
  bool isFavoriteActive = false;
  bool isFemaleActive = false;
  bool isMaleActive = false;

  @override
  void initState() {
    super.initState();
    isStarActive = widget.initialStarActive;
    isFavoriteActive = widget.initialFavoriteActive;
    isFemaleActive = widget.initialFemaleActive;
    isMaleActive = widget.initialMaleActive;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 5,
      children: [
        const Text(
          'Sort by',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w300,
            color: AppColors.colorTextBlack,
          ),
        ),
        UtilityButton(
          img: '',
          text: 'A→Z',
          color: isStarActive ? AppColors.background : AppColors.mainBlueColor,
          width: 47,
          height: 21,
        ),
        CustomButton(
          icon: SvgPicture.asset(
            isStarActive
                ? 'assets/images/icons/rating-star-active.svg'
                : 'assets/images/icons/rating-star-stroke.svg',
          ),
          width: 22,
          height: 22,
          onCallBack: widget.doctor == null
              ? null
              : () async {
                  setState(() => isStarActive = true);
                  await context.pushNamed('personal_rating');
                  setState(() => isStarActive = false);
                },
          bgColor: isStarActive
              ? AppColors.mainBlueColor
              : AppColors.background,
        ),
        CustomButton(
          icon: SvgPicture.asset(
            isFavoriteActive
                ? 'assets/images/icons/favorite_active_white.svg'
                : 'assets/images/icons/favorite-small-stroke.svg',
          ),
          width: 22,
          height: 22,
          onCallBack: widget.doctor == null
              ? null
              : () async {
                  setState(() => isFavoriteActive = true);
                  await context.pushNamed('personal_favorite');
                  setState(() => isFavoriteActive = false);
                },
          bgColor: isFavoriteActive
              ? AppColors.mainBlueColor
              : AppColors.background,
        ),

        CustomButton(
          icon: SvgPicture.asset(
            isFemaleActive
                ? 'assets/images/icons/female-active.svg'
                : 'assets/images/icons/female.svg',
          ),
          onCallBack: widget.doctor == null
              ? null
              : () async {
                  setState(() => isFemaleActive = true);
                  await context.pushNamed('personal_female');
                  setState(() => isFemaleActive = false);
                },
          bgColor: isFemaleActive
              ? AppColors.mainBlueColor
              : AppColors.background,
          width: 22,
          height: 22,
        ),

        CustomButton(
          icon: SvgPicture.asset(
            isMaleActive
                ? 'assets/images/icons/male-active.svg'
                : 'assets/images/icons/male.svg',
          ),
          onCallBack: widget.doctor == null
              ? null
              : () async {
                  setState(() => isMaleActive = true);
                  await context.pushNamed('personal_male');
                  setState(() => isMaleActive = false);
                },
          bgColor: isMaleActive
              ? AppColors.mainBlueColor
              : AppColors.background,
          width: 22,
          height: 22,
        ),
      ],
    );
  }
}
