import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StarRating extends StatefulWidget {
  final int maxStars;
  final int initialRating;
  final double starSize;
  final Color activeColor;
  final Color inactiveColor;
  final Color backgroundColor;
  final ValueChanged<int>? onRatingChanged;

  const StarRating({
    super.key,
    this.maxStars = 5,
    this.initialRating = 2,
    this.starSize = 12,
    this.activeColor = AppColors.mainBlueColor,
    this.inactiveColor = const Color(0xFFB0BEC5),
    this.backgroundColor = AppColors.background,
    this.onRatingChanged,
  });

  @override
  State<StarRating> createState() => _StarRatingState();
}

class _StarRatingState extends State<StarRating> {
  late int _rating;

  @override
  void initState() {
    super.initState();
    _rating = widget.initialRating;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(23),
        color: AppColors.background,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: List.generate(widget.maxStars, (index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                _rating = index + 1;
                widget.onRatingChanged?.call(_rating);
              });
            },
            child: SvgPicture.asset(
              index < _rating
                  ? 'assets/images/icons/rating-star-fill.svg'
                  : 'assets/images/icons/rating-star-stroke.svg',
            ),
          );
        }),
      ),
    );
  }
}
