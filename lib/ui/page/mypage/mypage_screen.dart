import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth/login_page.dart';

class MyPageScreen extends StatelessWidget {
  const MyPageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('마이페이지')),
      body: ListView(
        children: [
          // My Profile Section
          Container(
            padding: const EdgeInsets.all(24),
            color: Colors.grey[50],
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.grey,
                  child: Icon(Icons.person, size: 40, color: Colors.white),
                ),
                const SizedBox(height: 16),
                const Text(
                  '나에 대한 기록',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () {
                    // Navigate to My Profile Detail
                  },
                  child: const Text('기록하러 가기'),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // Settings
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text('알림 설정'),
            trailing: Switch(value: true, onChanged: (val) {}),
          ),
          ListTile(
            leading: const Icon(Icons.payment),
            title: const Text('구독/결제 관리'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.backup),
            title: const Text('백업'),
            onTap: () {
              Get.dialog(
                const AlertDialog(
                  title: Text('알림'),
                  content: Text('준비 중인 기능입니다.'),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('언어 설정'),
            trailing: const Text('한국어'),
            onTap: () {},
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.help),
            title: const Text('고객지원'),
            onTap: () {},
          ),

          const SizedBox(height: 24),

          TextButton(
            onPressed: () {
              Get.offAll(() => const LoginPage());
            },
            child: const Text('로그아웃', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
