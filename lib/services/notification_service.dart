import 'dart:async';
import '../models/app_notification.dart';

class NotificationService {
  NotificationService._() {
    _controller = StreamController<List<AppNotification>>.broadcast();
  }
  static final NotificationService _instance = NotificationService._();
  factory NotificationService() => _instance;

  late final StreamController<List<AppNotification>> _controller;
  Stream<List<AppNotification>> get _stream => _controller.stream;

  // 👉 Úsalo en los widgets (replay por suscriptor)
  Stream<List<AppNotification>> subscribe() {
    final out = StreamController<List<AppNotification>>();
    // 1) entrega el estado actual de una
    out.add(List.unmodifiable(_items));
    // 2) reenvía los cambios futuros
    final sub = _stream.listen(out.add);
    out.onCancel = () => sub.cancel();
    return out.stream;
  }

  final List<AppNotification> _items = [];
  Timer? _hydrationTimer;

  void _emit() => _controller.add(List.unmodifiable(_items));

  // ===== CRUD =====
  void add(AppNotification n) {
    _items.insert(0, n);
    _emit();
  }

  void removeById(String id) {
    _items.removeWhere((e) => e.id == id);
    _emit();
  }

  void markAsRead(String id) {
    final i = _items.indexWhere((e) => e.id == id);
    if (i != -1) {
      _items[i].read = true;
      _emit();
    }
  }

  void markAllRead() {
    for (final n in _items) n.read = true;
    _emit();
  }

  void clearAll() {
    _items.clear();
    _emit();
  }

  // ===== HIDRATACIÓN (auto) =====
  void startHydrationReminders({Duration every = const Duration(seconds: 20)}) {
    stopHydrationReminders(); // evita timers duplicados
    // feedback inmediato
    add(AppNotification(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: '¡Hora de hidratarse!',
      message: 'Bebe un vaso de agua 💧',
    ));
    _hydrationTimer = Timer.periodic(every, (_) {
      add(AppNotification(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: '¡Hora de hidratarse!',
        message: 'Bebe un vaso de agua 💧',
      ));
    });
  }

  void stopHydrationReminders() {
    _hydrationTimer?.cancel();
    _hydrationTimer = null;
  }

  // ===== GEOFENCE (simulado) =====
  void simulateGeofence({String place = 'Parque'}) {
    add(AppNotification(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Cerca de $place',
      message: 'Aprovecha y camina 10 minutos 🚶',
    ));
  }

  void dispose() {
    _hydrationTimer?.cancel();
    _controller.close();
  }
}

// única instancia global
final notificationService = NotificationService();
