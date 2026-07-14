import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';
import '../../discover/views/discover_screen.dart';
import '../../chat_list/views/chat_list_screen.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/app_strings.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Obx(() => IndexedStack(
        index: controller.tabIndex.value,
        children: [
          const DiscoverScreen(),
          const ChatListScreen(),
          const Center(child: Text("Groups")), // Placeholder
          const Center(child: Text("Events")), // Placeholder
        ],
      )),
      bottomNavigationBar: Container(
        height: 84, // Plus safe area if needed
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: AppColors.lightSlate, width: 1),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildNavItem(
                  context,
                  icon: CupertinoIcons.compass,
                  label: AppStrings.navDiscover,
                  index: 0,
                ),
                _buildNavItem(
                  context,
                  icon: CupertinoIcons.chat_bubble_text,
                  label: AppStrings.navChat,
                  index: 1,
                ),
                _buildNavItem(
                  context,
                  icon: CupertinoIcons.person_3,
                  label: AppStrings.navGroups,
                  index: 2,
                ),
                _buildNavItem(
                  context,
                  icon: CupertinoIcons.calendar,
                  label: AppStrings.navEvents,
                  index: 3,
                ),
              ],
            )),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, {required IconData icon, required String label, required int index}) {
    final isSelected = controller.tabIndex.value == index;
    final color = isSelected ? AppColors.primary : AppColors.mediumLightSlate;
    
    return GestureDetector(
      onTap: () => controller.changeTabIndex(index),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.only(top: 12),
        width: 64, // Touch target
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: color,
              size: 26,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
