import 'package:flutter/material.dart';

enum NotificationType { cashback, booking, reminder }

class MovieNotification {
  final String title;
  final String description;
  final String timeText;
  final NotificationType type;
  final bool isUnread;

  MovieNotification({
    required this.title,
    required this.description,
    required this.timeText,
    required this.type,
    this.isUnread = false,
  });

  IconData get icon {
    switch (type) {
      case NotificationType.cashback:
        return Icons.card_giftcard;
      case NotificationType.booking:
        return Icons.verified_outlined;
      case NotificationType.reminder:
        return Icons.alarm;
    }
  }
}
