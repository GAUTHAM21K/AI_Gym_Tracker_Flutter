import 'package:flutter/material.dart';
import 'package:gymtracker/screens/add_exercise_screen.dart';
import 'package:gymtracker/screens/dashboard_screen.dart';
import 'package:gymtracker/screens/profile_screen.dart';
import 'package:gymtracker/widgets/navbar_widget.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 1;

  final List<Widget> pages = [
    DashboardScreen(),
    AddExerciseScreen(),
    ProfileScreen(),
  ];

  final List<IconData> icons = [
    Icons.graphic_eq_outlined,
    Icons.add_circle_outline_outlined,
    Icons.person_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          IndexedStack(index: selectedIndex, children: pages),
          Align(
            alignment: Alignment.bottomCenter,
            child: NavbarWidget(
              currentIndex: selectedIndex,
              items: const [
                Icons.graphic_eq_outlined,
                Icons.add_circle_outline_outlined,
                Icons.person_rounded,
              ],
              onTap: (index) => setState(() => selectedIndex = index),
            ),
          ),
        ],
      ),
    );
  }
}
