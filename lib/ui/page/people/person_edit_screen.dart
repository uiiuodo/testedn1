import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'person_edit_controller.dart';
import '../../widgets/primary_button.dart';

class PersonEditScreen extends StatelessWidget {
  final String? personId;

  const PersonEditScreen({super.key, this.personId});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PersonEditController(personId: personId));

    return Scaffold(
      appBar: AppBar(
        title: Text(personId == null ? '사람 추가' : '사람 수정'),
        actions: [
          TextButton(
            onPressed: () {
              // Group selection dialog
              _showGroupSelectionDialog(context, controller);
            },
            child: const Text('그룹 설정'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Basic Info
            TextField(
              controller: controller.nameController,
              decoration: const InputDecoration(labelText: '이름 (필수)'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller.nicknameController,
              decoration: const InputDecoration(labelText: '애칭'),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: controller.birthDate.value ?? DateTime.now(),
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                );
                if (date != null) {
                  controller.birthDate.value = date;
                }
              },
              child: AbsorbPointer(
                child: Obx(
                  () => TextField(
                    decoration: InputDecoration(
                      labelText: '생년월일',
                      hintText: controller.birthDate.value != null
                          ? DateFormat(
                              'yyyy-MM-dd',
                            ).format(controller.birthDate.value!)
                          : '선택해주세요',
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller.phoneController,
              decoration: const InputDecoration(labelText: '전화번호'),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller.addressController,
              decoration: const InputDecoration(labelText: '주소'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller.emailController,
              decoration: const InputDecoration(labelText: '이메일'),
              keyboardType: TextInputType.emailAddress,
            ),

            const SizedBox(height: 32),
            const Divider(),

            // Anniversary Section
            _buildSectionHeader(
              '기념일',
              () => _showAddAnniversaryDialog(context, controller),
            ),
            Obx(
              () => Column(
                children: controller.anniversaries
                    .map(
                      (anniv) => ListTile(
                        title: Text(anniv.title),
                        subtitle: Text(
                          DateFormat('yyyy-MM-dd').format(anniv.date),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, size: 20),
                          onPressed: () =>
                              controller.anniversaries.remove(anniv),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),

            const Divider(),

            // Memo Section
            _buildSectionHeader(
              '메모',
              () => _showAddMemoDialog(context, controller),
            ),
            Obx(
              () => Column(
                children: controller.memos
                    .map(
                      (memo) => Card(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(memo.content),
                              const SizedBox(height: 4),
                              Text(
                                DateFormat(
                                  'yyyy-MM-dd HH:mm',
                                ).format(memo.createdAt),
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),

            const Divider(),

            // Preference Section
            _buildSectionHeader(
              '취향 기록',
              () => _showAddPreferenceDialog(context, controller),
            ),
            Obx(
              () => Column(
                children: controller.preferences
                    .map(
                      (pref) => Card(
                        child: ListTile(
                          title: Text(pref.title),
                          subtitle: Text(
                            '선호: ${pref.like ?? '-'} / 비선호: ${pref.dislike ?? '-'}',
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),

            const SizedBox(height: 32),
            PrimaryButton(
              text: personId == null ? '등록하기' : '수정하기',
              onPressed: controller.savePerson,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback onAdd) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        TextButton.icon(
          onPressed: onAdd,
          icon: const Icon(Icons.add),
          label: const Text('추가'),
        ),
      ],
    );
  }

  void _showGroupSelectionDialog(
    BuildContext context,
    PersonEditController controller,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('그룹 선택'),
        content: Obx(
          () => Column(
            mainAxisSize: MainAxisSize.min,
            children: controller.groups
                .map(
                  (group) => RadioListTile(
                    title: Text(group.name),
                    value: group.id,
                    groupValue: controller.selectedGroupId.value,
                    onChanged: (value) {
                      if (value != null) {
                        controller.selectedGroupId.value = value;
                        Get.back();
                      }
                    },
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }

  void _showAddAnniversaryDialog(
    BuildContext context,
    PersonEditController controller,
  ) {
    final titleController = TextEditingController();
    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('기념일 추가'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: '기념일 이름'),
            ),
            const SizedBox(height: 16),
            StatefulBuilder(
              builder: (context, setState) => ListTile(
                title: Text(DateFormat('yyyy-MM-dd').format(selectedDate)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: selectedDate,
                    firstDate: DateTime(1900),
                    lastDate: DateTime(2100),
                  );
                  if (date != null) {
                    setState(() => selectedDate = date);
                  }
                },
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('취소')),
          TextButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                controller.addAnniversary(titleController.text, selectedDate);
                Get.back();
              }
            },
            child: const Text('추가'),
          ),
        ],
      ),
    );
  }

  void _showAddMemoDialog(
    BuildContext context,
    PersonEditController controller,
  ) {
    final contentController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('메모 추가'),
        content: TextField(
          controller: contentController,
          decoration: const InputDecoration(labelText: '내용'),
          maxLines: 3,
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('취소')),
          TextButton(
            onPressed: () {
              if (contentController.text.isNotEmpty) {
                controller.addMemo(contentController.text);
                Get.back();
              }
            },
            child: const Text('추가'),
          ),
        ],
      ),
    );
  }

  void _showAddPreferenceDialog(
    BuildContext context,
    PersonEditController controller,
  ) {
    final titleController = TextEditingController();
    final likeController = TextEditingController();
    final dislikeController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('취향 추가'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: '카테고리 (예: 음식)'),
              ),
              TextField(
                controller: likeController,
                decoration: const InputDecoration(labelText: '선호'),
              ),
              TextField(
                controller: dislikeController,
                decoration: const InputDecoration(labelText: '비선호'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('취소')),
          TextButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                controller.addPreference(
                  titleController.text,
                  likeController.text.isNotEmpty ? likeController.text : null,
                  dislikeController.text.isNotEmpty
                      ? dislikeController.text
                      : null,
                );
                Get.back();
              }
            },
            child: const Text('추가'),
          ),
        ],
      ),
    );
  }
}
