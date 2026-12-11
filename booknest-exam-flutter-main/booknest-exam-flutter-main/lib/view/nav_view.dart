import 'package:booknest_exam/controller/nav_controller.dart';
import 'package:booknest_exam/view/home_view.dart';
import 'package:booknest_exam/view/profile_view.dart';
import 'package:booknest_exam/view/saved_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NavView extends StatelessWidget {
  NavView({super.key});

  final NavController controller = Get.put(NavController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: SafeArea(
          child: IndexedStack(
            index: controller.selectedIndex.value,
            children: [HomeView(), const SavedView(), const ProfileView()],
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected: (index) {
            FocusScope.of(context).unfocus();
            controller.changeTab(index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.bookmark_border),
              selectedIcon: Icon(Icons.bookmark),
              label: 'Saved',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
