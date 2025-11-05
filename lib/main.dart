import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CvScreen(),
    );
  }
}

class CvScreen extends StatelessWidget {
  const CvScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("السيرة الذاتية"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 8,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // صورة الشخصية
                  const CircleAvatar(
                    radius: 60,
                    backgroundImage: AssetImage('assets/profile.jpg'),
                  ),
                  const SizedBox(height: 16),

                  // الاسم و الوظيفة
                  const Text(
                    "   احمد مكي",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const Text(
                    "مطور تطبيقات Flutter",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // معلومات الاتصال
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.phone, color: Colors.blueAccent),
                      SizedBox(width: 8),
                      Text("+967 773412339"),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.email, color: Colors.blueAccent),
                      SizedBox(width: 8),
                      Text("ahmedmakki@gmail.com"),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // قسم المهارات
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "المهارات",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueAccent,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: const [
                      SkillChip(label: "Flutter"),
                      SkillChip(label: "Dart"),
                      SkillChip(label: "Firebase"),
                      SkillChip(label: "UI/UX"),
                      SkillChip(label: "Git"),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // نبذة مختصرة
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "نبذة عني",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueAccent,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "أنا مطور تطبيقات Flutter بخبرة تزيد عن 3 سنوات في بناء تطبيقات حديثة وسريعة الأداء لأنظمة Android و iOS. أهوى تصميم واجهات المستخدم الجميلة والتجارب البسيطة.",
                    style: TextStyle(fontSize: 16, height: 1.5),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SkillChip extends StatelessWidget {
  final String label;
  const SkillChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: Colors.blue.shade50,
      labelStyle: const TextStyle(color: Colors.blueAccent),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    );
  }
}
