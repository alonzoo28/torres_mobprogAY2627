class CustomInfo {
  final String userName;
  final String message;
  final String time;
  final String? userAvatar;
  final bool isRead;

  const CustomInfo({
    required this.userName,
    required this.message,
    required this.time,
    this.userAvatar,
    this.isRead = false,
  });
}