// ignore_for_file: public_member_api_docs, sort_constructors_first
enum NotificationType {
  flash,
  alert,
  review,
  payment,
  delivery,
  order,
  profile,
}

class NotificationListItem {
  String title;
  String subTitle;
  String timeAgo;
  NotificationType type;
  bool isRead;

  NotificationListItem({
    required this.title,
    required this.subTitle,
    required this.timeAgo,
    required this.type,
    this.isRead = false,
  });

  NotificationListItem copyWith({
    String? title,
    String? subTitle,
    String? timeAgo,
    NotificationType? type,
  }) {
    return NotificationListItem(
      title: title ?? this.title,
      subTitle: subTitle ?? this.subTitle,
      timeAgo: timeAgo ?? this.timeAgo,
      type: type ?? this.type,
    );
  }
}

List<NotificationListItem> todayList = [
  NotificationListItem(
    title: 'Order Shipped',
    subTitle:
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ',
    type: NotificationType.order,
    timeAgo: '1h',
  ),
  NotificationListItem(
    title: 'Flash Sale Alert',
    subTitle:
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ',
    type: NotificationType.flash,
    timeAgo: '1h',
  ),
  NotificationListItem(
    title: 'Product Review Request',
    subTitle:
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ',
    type: NotificationType.review,
    timeAgo: '1h',
  ),
];

List<NotificationListItem> oldList = [
  NotificationListItem(
    title: 'Order Shipped',
    subTitle:
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ',
    type: NotificationType.order,
    timeAgo: '1d',
  ),
  NotificationListItem(
    title: 'New Paypal Added',
    subTitle:
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ',
    type: NotificationType.payment,
    timeAgo: '1d',
  ),
];
