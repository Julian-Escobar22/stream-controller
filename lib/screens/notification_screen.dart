import 'package:flutter/material.dart';
import '../components/notification_list.dart';
import '../services/notification_service.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notificaciones'),
        actions: [
          IconButton(
            tooltip: 'Marcar todo leído',
            onPressed: notificationService.markAllRead,
            icon: const Icon(Icons.done_all),
          ),
        ],
      ),
      body: const NotificationList(),
    );
  }
}
