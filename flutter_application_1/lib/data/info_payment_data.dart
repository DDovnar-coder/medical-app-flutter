class InfoItem {
  final String title;
  final String value;

  const InfoItem({required this.title, required this.value});
}

class InfoSectionData {
  final List<InfoItem> items;

  InfoSectionData({required this.items});
}

final List<InfoSectionData> screenData = [
  InfoSectionData(
    items: [
      InfoItem(title: 'Date / Hour', value: 'Month 24, Year / 10:00 AM'),
      InfoItem(title: 'Duration', value: '30 Minutes'),
      InfoItem(title: 'Booking for', value: 'Another Person'),
    ],
  ),
  InfoSectionData(
    items: [
      InfoItem(title: 'Amount', value: '\$100.00'),
      InfoItem(title: 'Duration', value: '30 Minutes'),
      InfoItem(title: 'Total', value: '\$100'),
    ],
  ),
];
