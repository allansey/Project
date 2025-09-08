import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'course_search_screen.dart';
import 'application_tracker_screen.dart';
import 'study_plan_screen.dart';
import 'profile_screen.dart';
import './hostel_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const CourseSearchScreen(),
    const ApplicationTrackerScreen(),
    const StudyPlanScreen(),
    const HostelScreen(),
    const ProfileScreen(),
  ];

  // final List<String> _appBarTitles = [
  //   'Course Search',
  //   'Application Tracker',
  //   'Study Plan',
  //   'Hostels',
  //   'Profile',
  // ];

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('KNUST Programme Finder'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              authProvider.logout();
            },
          ),
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.checklist),
            label: 'Applications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.schedule),
            label: 'Study Plan',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.hotel), label: 'Hostels'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
