// ui/screens/notifications_screen.dart
import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notifications'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          NotificationTile(
            title: 'Booking Confirmed',
            message: 'Your booking at Tech Hub Central has been confirmed',
            time: '10 min ago',
            isRead: false,
          ),
          Divider(),
          NotificationTile(
            title: 'Reminder',
            message: 'Your booking at Creative Space starts in 2 hours',
            time: 'Yesterday',
            isRead: true,
          ),
          Divider(),
          NotificationTile(
            title: 'Special Offer',
            message: 'Get 20% off your next booking this week',
            time: '2 days ago',
            isRead: true,
          ),
        ],
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  final String title;
  final String message;
  final String time;
  final bool isRead;

  const NotificationTile({
    required this.title,
    required this.message,
    required this.time,
    required this.isRead,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 8,
        height: 8,
        margin: EdgeInsets.only(top: 12),
        decoration: BoxDecoration(
          color: isRead ? Colors.transparent : Theme.of(context).primaryColor,
          shape: BoxShape.circle,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(message),
          SizedBox(height: 4),
          Text(
            time,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}