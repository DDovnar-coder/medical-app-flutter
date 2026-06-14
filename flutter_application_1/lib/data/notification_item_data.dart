class NotificationItem {
  final String title;
  bool isEnabled;

  NotificationItem({required this.title, required this.isEnabled});
}

final List<NotificationItem> notificationItems = [
  NotificationItem(title: 'General Notification', isEnabled: true),
  NotificationItem(title: 'Sound', isEnabled: true),
  NotificationItem(title: 'Sound Call', isEnabled: true),
  NotificationItem(title: 'Vibrate', isEnabled: false),
  NotificationItem(title: 'Special Offers', isEnabled: false),
  NotificationItem(title: 'Payments', isEnabled: true),
  NotificationItem(title: 'Promo And Discount', isEnabled: false),
  NotificationItem(title: 'Cashback', isEnabled: true),
];
