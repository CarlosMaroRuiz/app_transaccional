import 'package:flutter/material.dart';
import 'package:movil_trans/common/iu/widgets/app_bottom_navigation.dart';
import 'package:movil_trans/features/examenes/presentation/pages/create_exam_page.dart';
import 'package:movil_trans/features/examenes/presentation/pages/exams_list_page.dart';



class MainNavigation extends StatefulWidget {
  const MainNavigation({Key? key}) : super(key: key);

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  

  final List<Widget> _pages = [
    CreateExamPage(),
    ExamsListPage(),
  ];
  
  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
      ),
    );
  }
}