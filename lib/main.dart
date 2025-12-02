import 'package:flutter/material.dart';
import 'homepage.dart';
import 'SearchPage.dart';
import 'SettingsPage.dart';
import 'AccountPage.dart';
void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;

  final List<Widget> pages = [
    HomePage(),
    SearchPage(),
    SettingsPage(),
    AccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: pages[currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          unselectedItemColor: Colors.grey[600],
          selectedItemColor: Colors.blue[800],
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: "بحث"),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: "إعدادات"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "حساب"),
          ],
        ),
      ),
    );
  }
}
