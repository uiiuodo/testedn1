import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home_controller.dart';
import '../people/people_list_screen.dart';
import '../calendar/group_calendar_screen.dart';
import '../mypage/mypage_screen.dart';
import '../../theme/app_colors.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return Scaffold(
      body: Obx(() {
        switch (controller.tabIndex.value) {
          case 0:
            return const PeopleListScreen();
          case 1:
            return const GroupCalendarScreen();
          case 2:
            return const MyPageScreen();
          default:
            return const PeopleListScreen();
        }
      }),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.tabIndex.value,
          onTap: controller.changeTab,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.people), label: '사람'),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today),
              label: '캘린더',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: '마이'),
          ],
        ),
      ),
    );
  }
}
