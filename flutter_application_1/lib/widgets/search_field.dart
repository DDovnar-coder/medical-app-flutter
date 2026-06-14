import 'package:flutter/material.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchField extends StatefulWidget {
  final bool showSearch;
  final bool showVoiceChat;
  final String? hintText;
  final Color? color;
  final double? fontSize;
  final VoidCallback? onSuffixPressed;

  const SearchField({
    super.key,
    this.showSearch = false,
    this.showVoiceChat = false,
    this.hintText,
    this.color,
    this.fontSize,
    this.onSuffixPressed,
  });

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        isDense: true,
        contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        hintText: widget.hintText ?? 'Search...',
        hintStyle: TextStyle(
          fontSize: widget.fontSize ?? 16,
          fontWeight: FontWeight.w400,
          color: widget.color ?? AppColors.background,
        ),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide.none,
        ),
        prefixIconConstraints: widget.showSearch
            ? const BoxConstraints(minWidth: 0, minHeight: 0)
            : null,
        prefixIcon: widget.showSearch
            ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: SvgPicture.asset('assets/images/icons/search.svg'),
              )
            : null,
        suffixIconConstraints: widget.showVoiceChat
            ? const BoxConstraints(minWidth: 0, minHeight: 0)
            : null,
        suffixIcon: widget.showVoiceChat
            ? Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: GestureDetector(
                  onTap: widget.onSuffixPressed,
                  child: SvgPicture.asset('assets/images/icons/voice-chat.svg'),
                ),
              )
            : null,
      ),
      style: TextStyle(
        color: Colors.black,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.0,
      ),
    );
  }
}
