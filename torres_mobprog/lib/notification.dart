class AppNotification {
  final String userName;
  final String message;
  final String time;
  final String? userAvatar;
  final bool isRead;

  const AppNotification({
    required this.userName,
    required this.message,
    required this.time,
    this.userAvatar,
    this.isRead = false,
  });
}