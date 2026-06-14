import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/message.dart';
import 'package:flutter_application_1/data/mock_message_data.dart';
import 'package:flutter_application_1/screens/message_bubble.dart';
import 'package:flutter_application_1/widgets/chat_input_bar.dart';
import 'package:flutter_application_1/widgets/voice_message_bubble.dart';

import '../widgets/appbar_chat.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = mockMessage;

    return Scaffold(
      appBar: AppbarChat(title: 'Dr. Olivia Turner'),
      body: Column(
        children: [
          const SizedBox(height: 37),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: ListView.separated(
                itemCount: mockMessage.length,
                itemBuilder: (context, index) {
                  final msg = items[index];

                  if (msg.type == MessageType.voice) {
                    return VoiceMessageBubble(message: msg);
                  }

                  return MessageBubble(message: msg);
                },
                separatorBuilder: (_, __) => const SizedBox(height: 15),
              ),
            ),
          ),
          const SizedBox(height: 37),
          ChatInputBar(),
        ],
      ),
    );
  }
}
