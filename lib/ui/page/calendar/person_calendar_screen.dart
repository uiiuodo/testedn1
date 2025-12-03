import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class PersonCalendarScreen extends StatefulWidget {
  final String personId;

  const PersonCalendarScreen({super.key, required this.personId});

  @override
  State<PersonCalendarScreen> createState() => _PersonCalendarScreenState();
}

class _PersonCalendarScreenState extends State<PersonCalendarScreen> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('개인 캘린더')),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2020, 10, 16),
            lastDay: DateTime.utc(2030, 3, 14),
            focusedDay: _focusedDay,
            calendarFormat: _calendarFormat,
            selectedDayPredicate: (day) {
              return isSameDay(_selectedDay, day);
            },
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            onFormatChanged: (format) {
              setState(() {
                _calendarFormat = format;
              });
            },
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },
          ),
          const Expanded(child: Center(child: Text('일정이 없습니다.'))),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Add schedule
        },
        label: const Text('이 사람과의 일정 추가하기'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
