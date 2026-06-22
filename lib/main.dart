import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/order_screen.dart';
import 'screens/notifications_screen.dart';
import 'services/order_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await OrderRepository.instance.init();
  runApp(const DoorsmeerApp());
}

class DoorsmeerApp extends StatelessWidget {
  const DoorsmeerApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData.from(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
    );

    final theme = base.copyWith(
      useMaterial3: true,
      cardTheme: base.cardTheme.copyWith(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );

    return MaterialApp(
      title: 'Doorsmeer',
      theme: theme,
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selected = 0;

  static const List<Widget> _pages = <Widget>[
    HomeScreen(),
    OrderScreen(),
    NotificationsScreen(),
  ];

  void _onTap(int idx) => setState(() => _selected = idx);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _pages[_selected]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selected,
        onDestinationSelected: _onTap,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.shopping_bag), label: 'Order'),
          NavigationDestination(
            icon: Icon(Icons.notifications),
            label: 'Notifikasi',
          ),
        ],
      ),
    );
  }
}
