import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'person_detail_controller.dart';
import 'person_edit_screen.dart';
import '../calendar/person_calendar_screen.dart';
import '../../widgets/primary_button.dart';

class PersonDetailScreen extends StatelessWidget {
  final String personId;

  const PersonDetailScreen({super.key, required this.personId});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PersonDetailController(personId));

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              await Get.to(() => PersonEditScreen(personId: personId));
              controller.loadPerson(); // Refresh after edit
            },
          ),
        ],
      ),
      body: Obx(() {
        final person = controller.person.value;
        if (person == null) {
          return const Center(child: Text('사람 정보를 찾을 수 없습니다.'));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Info
              Text(
                person.name,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              if (person.birthDate != null)
                Text(
                  '${DateFormat('yyyy.MM.dd').format(person.birthDate!)} (만 ${_calculateAge(person.birthDate!)}세)',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              if (person.phone != null) Text(person.phone!),
              if (person.address != null) Text(person.address!),
              if (person.email != null) Text(person.email!),

              const SizedBox(height: 24),

              // Anniversaries
              if (person.anniversaries.isNotEmpty) ...[
                Text('기념일', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                ...person.anniversaries.map(
                  (anniv) => Card(
                    child: ListTile(
                      title: Text(anniv.title),
                      subtitle: Text(
                        DateFormat('yyyy-MM-dd').format(anniv.date),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // Memos
              if (person.memos.isNotEmpty) ...[
                Text('메모', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                ...person.memos.map(
                  (memo) => Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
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
                ),
                const SizedBox(height: 24),
              ],

              // Preferences
              if (person.preferences.isNotEmpty) ...[
                Text('취향 기록', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                ...person.preferences.map(
                  (pref) => Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            pref.title,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(child: Text('선호: ${pref.like ?? '-'}')),
                              Expanded(
                                child: Text('비선호: ${pref.dislike ?? '-'}'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],

              PrimaryButton(
                text: '개인 캘린더로 이동하기',
                onPressed: () {
                  Get.to(() => PersonCalendarScreen(personId: personId));
                },
              ),
            ],
          ),
        );
      }),
    );
  }

  int _calculateAge(DateTime birthDate) {
    DateTime currentDate = DateTime.now();
    int age = currentDate.year - birthDate.year;
    int month1 = currentDate.month;
    int month2 = birthDate.month;
    if (month2 > month1) {
      age--;
    } else if (month1 == month2) {
      int day1 = currentDate.day;
      int day2 = birthDate.day;
      if (day2 > day1) {
        age--;
      }
    }
    return age;
  }
}
