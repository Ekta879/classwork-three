import 'package:classwork_three/pages/dashboard_page.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(seedColor: Colors.lightBlue);

    return MaterialApp(
      title: 'Classwork 3',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colorScheme,
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          backgroundColor: colorScheme.primaryContainer,
          foregroundColor: colorScheme.onPrimaryContainer,
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: colorScheme.primaryContainer,
          selectedItemColor: colorScheme.onPrimaryContainer,
          unselectedItemColor: colorScheme.onSurfaceVariant,
        ),
      ),
      home: const MyDashboard(),
    );
  }
}
