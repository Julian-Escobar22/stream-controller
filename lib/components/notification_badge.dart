import 'package:flutter/material.dart';
import '../services/notification_service.dart';
import '../models/app_notification.dart';

class NotificationBadge extends StatelessWidget {
  final VoidCallback? onTap;
  const NotificationBadge({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<AppNotification>>(
      stream: notificationService.subscribe(), 
      initialData: const <AppNotification>[],
      builder: (_, snap) {
        final unread = (snap.data ?? const <AppNotification>[])
            .where((e) => !e.read)
            .length;

        return InkWell(
          onTap: onTap,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(Icons.notifications, size: 28),
              if (unread > 0)
                Positioned(
                  right: -4,
                  top: -4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$unread',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
