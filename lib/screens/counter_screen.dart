import 'package:flutter/material.dart';
import '../components/notification_badge.dart';
import '../services/notification_service.dart';
import '../models/app_notification.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recordatorios saludables'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: NotificationBadge(
              onTap: () => Navigator.pushNamed(context, '/notifications'),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            StreamBuilder<List<AppNotification>>(
              stream: notificationService.subscribe(), // 👈
              initialData: const <AppNotification>[],
              builder: (_, snap) {
                final list = snap.data ?? const <AppNotification>[];
                final unread = list.where((e) => !e.read).length;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total: ${list.length}',
                        style: Theme.of(context).textTheme.titleMedium),
                    Text('No leídas: $unread',
                        style: Theme.of(context).textTheme.titleMedium),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),

            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton.icon(
                  onPressed: () => notificationService.startHydrationReminders(),
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Iniciar hidratación'),
                ),
                OutlinedButton.icon(
                  onPressed: notificationService.stopHydrationReminders,
                  icon: const Icon(Icons.stop),
                  label: const Text('Detener hidratación'),
                ),
                ElevatedButton.icon(
                  onPressed: () => notificationService.simulateGeofence(place: 'Parque'),
                  icon: const Icon(Icons.my_location),
                  label: const Text('Simular geocerca'),
                ),
                OutlinedButton.icon(
                  onPressed: () => notificationService.add(AppNotification(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    title: 'Pedido listo',
                    message: 'Tu pedido está listo para recoger 🛍️',
                  )),
                  icon: const Icon(Icons.shopping_bag),
                  label: const Text('Simular pedido'),
                ),
                TextButton.icon(
                  onPressed: notificationService.markAllRead,
                  icon: const Icon(Icons.mark_email_read_outlined),
                  label: const Text('Marcar todo como leído'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () => Navigator.pushNamed(context, '/notifications'),
                child: const Text('Ver todas las notificaciones →'),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Tip: pausa y vuelve a lanzar la hidratacion para ver las notifiaciones automaticas',
            ),
          ],
        ),
      ),
    );
  }
}
