enum MessageType { text, voice }

enum MessageOwner { me, other }

class Message {
  final String id;
  final String content;
  final String time;
  final MessageType type;
  final MessageOwner owner;
  final Duration? voiceDuration;

  const Message({
    required this.id,
    required this.content,
    required this.time,
    required this.type,
    required this.owner,
    this.voiceDuration,
  });
}

