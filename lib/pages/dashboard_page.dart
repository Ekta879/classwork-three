import 'package:classwork_three/pages/airthmetic_page.dart';
import 'package:classwork_three/pages/area_of_circle_page.dart';
import 'package:classwork_three/pages/simple_interest_page.dart';
import 'package:classwork_three/pages/student_page.dart';
import 'package:material_ui/material_ui.dart';

class MyDashboard extends StatefulWidget {
  const MyDashboard({super.key});

  @override
  State<MyDashboard> createState() => _MyDashboardState();
}

class _MyDashboardState extends State<MyDashboard> {
  int _selectedIndex = 0;
  List<Widget> lstBottomScreen = [
    const AreaOfCirclePage(),
    const SimpleInterestPage(),
    const AirthmeticPage(),
    const ListViewPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard 3'), centerTitle: true),
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.circle), label: 'AOC'),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: "SIP"),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate_rounded),
            label: "AP",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_outlined),
            label: 'Students',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
