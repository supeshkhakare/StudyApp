import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_model/providers/nav_provider.dart';
import '../widgets/custom_bottom_nav_bar.dart';
import 'home/home_screen.dart';
import 'syllabus/syllabus_screen.dart';
import 'performance/performance_screen.dart';
import 'planner/ai_study_planner_screen.dart';
import 'test/test_center_screen.dart';
import '../widgets/daily_tasks/add_task_bottom_sheet.dart';

/// Main navigation shell hosting the 5-item bottom navigation
/// Order:
/// 0 - Dashboard
/// 1 - Learning (Syllabus)
/// 2 - Planner (AI Study Planner)
/// 3 - Test (Test Center)
/// 4 - Analytics (Performance)
class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  Widget _getCurrentPage(int index) {
    switch (index) {
      case 0:
        return const HomeScreen();
      case 1:
        return const SyllabusScreen();
      case 2:
        return const AIStudyPlannerScreen();
      case 3:
        return const TestCenterScreen();
      case 4:
        return const PerformanceScreen();
      default:
        return const HomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Consumer<NavProvider>(
        builder: (context, navProvider, child) {
          final isMovingRight = navProvider.currentIndex > navProvider.previousIndex;

          return Stack(
            children: [
              // Changing body content with animated transitions
              Positioned.fill(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  switchInCurve: Curves.easeOut,
                  switchOutCurve: Curves.easeIn,
                  layoutBuilder: (Widget? currentChild, List<Widget> previousChildren) {
                    return Stack(
                      alignment: Alignment.topCenter,
                      children: <Widget>[
                        ...previousChildren,
                        if (currentChild != null) currentChild,
                      ],
                    );
                  },
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: (animation.status == AnimationStatus.reverse)
                            ? Offset(isMovingRight ? -0.2 : 0.2, 0.0)
                            : Offset(isMovingRight ? 0.2 : -0.2, 0.0),
                        end: Offset.zero,
                      ).animate(animation),
                      child: FadeTransition(
                        opacity: animation,
                        child: child,
                      ),
                    );
                  },
                  child: KeyedSubtree(
                    key: ValueKey<int>(navProvider.currentIndex),
                    child: _getCurrentPage(navProvider.currentIndex),
                  ),
                ),
              ),

              // Bottom Navigation Bar
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: CustomBottomNavBar(
                  currentIndex: navProvider.currentIndex,
                  onTap: (index) {
                    navProvider.setIndex(index);
                  },
                ),
              ),

              // Floating Action Button (Only on Dashboard)
              if (navProvider.currentIndex == 0)
                Positioned(
                  bottom: 84, // Positioned right above the bottom nav
                  right: 20,
                  child: FloatingActionButton(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => const AddTaskBottomSheet(),
                      );
                    },
                    backgroundColor: const Color(0xFF7C3AED), // Purple
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 28),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
