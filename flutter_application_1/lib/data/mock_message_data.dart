import '../data/message.dart';

final List<Message> mockMessage = [
  Message(
    id: '1',
    content: 'Здраствуйте, хочу записаться к вам на прием',
    time: '09:00',
    type: MessageType.text,
    owner: MessageOwner.me,
  ),
  Message(
    id: '2',
    content: 'Доброе утро, отлично, время записи есть на ... согласны?',
    time: '09:30',
    type: MessageType.text,
    owner: MessageOwner.other,
  ),
  Message(
    id: '3',
    content:
        'Да соглалсен, мне удобно но есть пару вопросов, которые хочу задать',
    time: '09:43',
    type: MessageType.text,
    owner: MessageOwner.me,
  ),
  Message(
    id: '4',
    content: '',
    time: '09:50',
    type: MessageType.voice,
    owner: MessageOwner.other,
    voiceDuration: Duration(minutes: 2, seconds: 50),
  ),
  Message(
    id: '5',
    content: 'Все понял, спасибо хорошего дня',
    time: '09:55',
    type: MessageType.text,
    owner: MessageOwner.me,
  ),
];
