import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../home/home_controller.dart';
import 'person_edit_screen.dart';
import 'person_detail_screen.dart';
import 'group_add_sheet.dart';
import '../notification/notification_center_screen.dart';
import '../../theme/app_colors.dart';

class PeopleListScreen extends StatelessWidget {
  const PeopleListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure controller is found (it should be put by HomePage or Bindings)
    final controller = Get.find<HomeController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('너기'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              Get.to(() => const NotificationCenterScreen());
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              onChanged: controller.search,
              decoration: InputDecoration(
                hintText: '검색',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[100],
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Obx(() {
              return Row(
                children: [
                  FilterChip(
                    label: const Text('전체'),
                    selected: controller.selectedGroupId.value == 'all',
                    onSelected: (selected) => controller.selectGroup('all'),
                    showCheckmark: false,
                    selectedColor: AppColors.primary.withOpacity(0.2),
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(color: Colors.grey[300]!),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ...controller.groups.map((group) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: FilterChip(
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Color(group.colorValue),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(group.name),
                          ],
                        ),
                        selected: controller.selectedGroupId.value == group.id,
                        onSelected: (selected) =>
                            controller.selectGroup(group.id),
                        showCheckmark: false,
                        selectedColor: Color(group.colorValue).withOpacity(0.3),
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: BorderSide(color: Colors.grey[300]!),
                        ),
                      ),
                    );
                  }).toList(),

                  // Add Group Button
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: ActionChip(
                      label: const Text('+ 그룹 추가'),
                      onPressed: () {
                        Get.bottomSheet(const GroupAddSheet());
                      },
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(color: Colors.grey[300]!),
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
          const SizedBox(height: 16),

          // People List
          Expanded(
            child: Obx(() {
              final people = controller.filteredPeople;
              if (people.isEmpty) {
                return const Center(child: Text('등록된 사람이 없습니다.'));
              }
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: people.length,
                separatorBuilder: (context, index) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final person = people[index];
                  // Find group color
                  final group = controller.groups.firstWhereOrNull(
                    (g) => g.id == person.groupId,
                  );
                  final color = group != null
                      ? Color(group.colorValue)
                      : Colors.grey;

                  return ListTile(
                    leading: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    title: Text(
                      person.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: person.nickname != null
                        ? Text(person.nickname!)
                        : null,
                    trailing: const Icon(Icons.drag_handle, color: Colors.grey),
                    onTap: () {
                      Get.to(() => PersonDetailScreen(personId: person.id));
                    },
                  );
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => const PersonEditScreen());
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
