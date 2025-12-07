import 'package:flutter/material.dart';
import 'second_page.dart'; // تأكد أن المسار صحيح

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController firstController = TextEditingController();
  TextEditingController secondController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('الصفحة الرئيسية'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: firstController,
              decoration: InputDecoration(
                labelText: 'الحقل الأول',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: secondController,
              decoration: InputDecoration(
                labelText: 'الحقل الثاني',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  secondController.text = firstController.text;
                });
              },
              child: Text('نسخ النص للحقل الثاني'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SecondPage(
                      passedText: firstController.text,
                    ),
                  ),
                );
              },
              child: Text('الانتقال للصفحة الثانية'),
            ),
          ],
        ),
      ),
    );
  }
}