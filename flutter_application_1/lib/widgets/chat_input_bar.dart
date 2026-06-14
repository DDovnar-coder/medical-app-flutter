import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/custombutton.dart';
import 'package:flutter_application_1/widgets/search_field.dart';
import 'package:flutter_svg/svg.dart';

class ChatInputBar extends StatefulWidget {
  const ChatInputBar({super.key});

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 30),
      color: AppColors.background,
      child: Row(
        children: [
          CustomButton(
            icon: SvgPicture.asset('assets/images/icons/clip.svg'),
            width: 36,
            height: 36,
            bgColor: AppColors.bgTextField,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: SearchField(
              showVoiceChat: true,
              hintText: 'Write Here...',
              fontSize: 12,
              color: AppColors.weakBlueColor,
            ),
          ),
          const SizedBox(width: 6),
          CustomButton(
            icon: SvgPicture.asset('assets/images/icons/send-message.svg'),
            width: 36,
            height: 36,
            bgColor: AppColors.mainBlueColor,
            edgeInsets: EdgeInsets.fromLTRB(11, 10, 8, 10),
          ),
        ],
      ),
    );
  }
}
