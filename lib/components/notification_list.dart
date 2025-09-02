import 'package:flutter/material.dart';
import '../services/notification_service.dart';
import '../models/app_notification.dart';

class NotificationList extends StatelessWidget {
  const NotificationList({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<AppNotification>>(
      stream: notificationService.subscribe(), 
      initialData: const <AppNotification>[],
      builder: (_, snap) {
        final items = snap.data ?? const <AppNotification>[];
        if (items.isEmpty) {
          return const Center(child: Text('Sin notificaciones'));
        }
        return ListView.separated(
          itemCount: items.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (_, i) {
            final n = items[i];
            return Dismissible(
              key: ValueKey(n.id),
              background: Container(color: Colors.red),
              onDismissed: (_) => notificationService.removeById(n.id),
              child: ListTile(
                leading: Icon(
                  n.read ? Icons.notifications_none : Icons.notification_important,
                  color: n.read ? Colors.grey : Colors.blue,
                ),
                title: Text(n.title),
                subtitle: Text(
                  '${n.message}\n${n.createdAt.toLocal()}',
                  maxLines: 3,
                ),
                isThreeLine: true,
                trailing: n.read
                    ? null
                    : TextButton(
                        onPressed: () => notificationService.markAsRead(n.id),
                        child: const Text('Leído'),
                      ),
              ),
            );
          },
        );
      },
    );
  }
}
