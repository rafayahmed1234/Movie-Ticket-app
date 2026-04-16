import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/models/notification_model.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<MovieNotification> notifications = [
    MovieNotification(
      title: 'Cashback',
      description: "You've got an cashback for the past ticket booking.",
      timeText: 'Now',
      type: NotificationType.cashback,
      isUnread: true,
    ),
    MovieNotification(
      title: 'Booking',
      description: 'Your ticket is successfully booking!',
      timeText: '1h',
      type: NotificationType.booking,
      isUnread: false,
    ),
    MovieNotification(
      title: 'Booking',
      description: 'Your ticket is successfully booking!',
      timeText: '6h',
      type: NotificationType.booking,
      isUnread: false,
    ),
    MovieNotification(
      title: 'Remider',
      description: 'Movie is starting in 22:00',
      timeText: '5d',
      type: NotificationType.reminder,
      isUnread: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
        return Scaffold(
      backgroundColor: const Color(0xFF15181D),
      body: Stack(
        children: [
          // Background
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.png',
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                _buildHeader(context),

                SizedBox(height: ResponsiveHelper.h(context, 10)),

                // List
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.fromLTRB(
                        ResponsiveHelper.horizontalPadding(context), 0,
                        ResponsiveHelper.horizontalPadding(context), 100),
                    itemCount: notifications.length,
                    itemBuilder: (context, index) {
                      return _buildNotificationCard(notifications[index]);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
        return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: ResponsiveHelper.horizontalPadding(context),
          vertical: ResponsiveHelper.h(context, 15)),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
              },
              child: Container(
                height: ResponsiveHelper.w(context, 45),
                width: ResponsiveHelper.w(context, 45),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.arrow_back_ios_new,
                    color: Colors.white, size: ResponsiveHelper.w(context, 20)),
              ),
            ),
          ),
          Text(
            'Notifications',
            style: GoogleFonts.kanit(
              color: Colors.white,
              fontSize: ResponsiveHelper.sp(context, 24),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard(MovieNotification notification) {
        return Container(
      margin: EdgeInsets.only(bottom: ResponsiveHelper.h(context, 16)),
      padding: EdgeInsets.all(ResponsiveHelper.w(context, 16)),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2128).withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon Container with Unread Dot
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: ResponsiveHelper.w(context, 50),
                width: ResponsiveHelper.w(context, 50),
                decoration: BoxDecoration(
                  color: const Color(0xFF2A2D34),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  notification.icon,
                  color: const Color(0xFFF6B027),
                  size: ResponsiveHelper.w(context, 24),
                ),
              ),
              if (notification.isUnread)
                Positioned(
                  top: -4,
                  left: -4,
                  child: Container(
                    height: ResponsiveHelper.w(context, 12),
                    width: ResponsiveHelper.w(context, 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF6B027),
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: const Color(0xFF1E2128), width: 2),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(width: ResponsiveHelper.w(context, 16)),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        notification.title,
                        style: GoogleFonts.kanit(
                          color: Colors.white,
                          fontSize: ResponsiveHelper.sp(context, 18),
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      notification.timeText,
                      style: GoogleFonts.kanit(
                        color: Colors.white.withValues(alpha: 0.4),
                        fontSize: ResponsiveHelper.sp(context, 14),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ResponsiveHelper.h(context, 4)),
                Text(
                  notification.description,
                  style: GoogleFonts.kanit(
                    color: Colors.white.withValues(alpha: 0.4),
                    fontSize: ResponsiveHelper.sp(context, 14),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
