import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/message.dart';

import '../theme/app_colors.dart';

class VoiceMessageBubble extends StatefulWidget {
  final Message message;

  const VoiceMessageBubble({super.key, required this.message});

  @override
  State<VoiceMessageBubble> createState() => _VoiceMessageBubbleState();
}

class _VoiceMessageBubbleState extends State<VoiceMessageBubble> {
  double _currentValue = 0.15;
  bool _isPlaying = false;
  double? duration;
  late double _totalSeconds;

  @override
  void initState() {
    super.initState();
    _totalSeconds = widget.message.voiceDuration?.inSeconds.toDouble() ?? 170;
  }

  String _formatDuration(double value) {
    final int totalSec = (value * _totalSeconds).round();
    final int min = totalSec ~/ 60;
    final int sec = totalSec % 60;
    return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
  }

  bool get isMe => widget.message.owner == MessageOwner.me;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: isMe
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 15),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(18),
                topRight: const Radius.circular(18),
                bottomLeft: Radius.circular(isMe ? 18 : 4),
                bottomRight: Radius.circular(isMe ? 4 : 18),
              ),
            ),
            child: Stack(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundImage: AssetImage(
                        'assets/images/logos/doctor-1.jpg',
                      ),
                    ),
                    const SizedBox(width: 6),

                    GestureDetector(
                      onTap: () => setState(() => _isPlaying = !_isPlaying),
                      child: Container(
                        width: 19,
                        height: 19,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.mainBlueColor,
                        ),
                        child: Icon(
                          _isPlaying ? Icons.pause : Icons.play_arrow,
                          color: Colors.white,
                          size: 15,
                        ),
                      ),
                    ),

                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        trackHeight: 3,
                        // trackShape: const RectangularSliderTrackShape(),
                        activeTrackColor: AppColors.mainBlueColor,
                        inactiveTrackColor: AppColors.weakBlueColor,
                        thumbColor: AppColors.mainBlueColor,
                        overlayShape: const RoundSliderOverlayShape(
                          overlayRadius: 10,
                        ),
                        thumbShape: const RoundSliderThumbShape(
                          enabledThumbRadius: 6,
                        ),
                      ),
                      child: Slider(
                        value: _currentValue,
                        min: 0,
                        max: 1,
                        onChanged: (double value) {
                          setState(() {
                            _currentValue = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                Positioned(
                  bottom: -5,
                  right: 9,
                  child: Text(
                    _formatDuration(_currentValue),
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w300,
                      color: AppColors.opacityBlue,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            widget.message.time,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w300,
              color: AppColors.opacityBlue,
            ),
          ),
        ],
      ),
    );
  }
}
