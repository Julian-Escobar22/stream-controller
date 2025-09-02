import 'dart:async';
import 'package:flutter/material.dart';
import '../models/app_notification.dart';
import '../services/notification_service.dart';

class NotificationModalListener extends StatefulWidget {
  final Widget child;
  const NotificationModalListener({super.key, required this.child});

  @override
  State<NotificationModalListener> createState() => _NotificationModalListenerState();
}

class _NotificationModalListenerState extends State<NotificationModalListener> {
  late StreamSubscription<List<AppNotification>> _sub;
  int _lastCount = 0;

  @override
  void initState() {
    super.initState();
    _sub = notificationService.subscribe().listen((list) { 
      if (list.length > _lastCount && list.isNotEmpty) {
        final newest = list.first;
        _showDialog(newest);
      }
      _lastCount = list.length;
    });
  }

  void _showDialog(AppNotification n) {
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(n.title),
        content: Text(n.message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              notificationService.markAsRead(n.id);
            },
            child: const Text('Marcar leído'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
