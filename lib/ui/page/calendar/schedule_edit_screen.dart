import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../widgets/primary_button.dart';

class ScheduleEditScreen extends StatefulWidget {
  const ScheduleEditScreen({super.key});

  @override
  State<ScheduleEditScreen> createState() => _ScheduleEditScreenState();
}

class _ScheduleEditScreenState extends State<ScheduleEditScreen> {
  final _titleController = TextEditingController();
  bool _allDay = false;
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(const Duration(hours: 1));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('일정')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                hintText: '일정을 입력하세요',
                border: InputBorder.none,
                hintStyle: TextStyle(fontSize: 20),
              ),
              style: const TextStyle(fontSize: 20),
            ),
            const Divider(),
            SwitchListTile(
              title: const Text('종일'),
              value: _allDay,
              onChanged: (val) {
                setState(() {
                  _allDay = val;
                });
              },
            ),
            ListTile(
              title: const Text('시작'),
              trailing: Text(DateFormat('yyyy-MM-dd HH:mm').format(_startDate)),
              onTap: () async {
                // Date/Time picker logic
              },
            ),
            ListTile(
              title: const Text('종료'),
              trailing: Text(DateFormat('yyyy-MM-dd HH:mm').format(_endDate)),
              onTap: () async {
                // Date/Time picker logic
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.repeat),
              title: const Text('반복 안 함'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text('알림 없음'),
              onTap: () {},
            ),
            const Divider(),
            SwitchListTile(
              title: const Text('기념일'),
              value: false,
              onChanged: (val) {},
            ),
            SwitchListTile(
              title: const Text('챙기기'),
              value: false,
              onChanged: (val) {},
            ),
            const SizedBox(height: 32),
            PrimaryButton(
              text: '추가하기',
              onPressed: () {
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }
}
