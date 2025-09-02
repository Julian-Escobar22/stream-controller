import 'package:flutter/material.dart';
import 'screens/counter_screen.dart';
import 'screens/notification_screen.dart';
import 'components/notification_modal_listener.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stream Controllers Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      routes: {
        '/': (_) => const CounterScreen(),
        '/notifications': (_) => const NotificationScreen(),
      },
      initialRoute: '/',
  
      builder: (context, child) =>
          NotificationModalListener(child: child ?? const SizedBox()),
    );
  }
}
