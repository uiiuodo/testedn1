import 'package:flutter/material.dart';

class NotificationCenterScreen extends StatelessWidget {
  const NotificationCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('알림 센터')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text(
            '기념일',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Card(child: ListTile(title: Text('D-5 안은영 생일'))),
          SizedBox(height: 24),
          Text(
            '챙기기',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Card(child: ListTile(title: Text('D-day 팀 막내 입사 1주년 축하'))),
        ],
      ),
    );
  }
}
