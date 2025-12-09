import 'package:flutter/material.dart';
class AccountPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // أيقونة الحساب كبيرة ومميزة
          Icon(
            Icons.account_circle,
            size: 100,
            color: Colors.blueAccent,
            semanticLabel: 'Account Icon',
          ),
          SizedBox(height: 16),
          Text(
            "صفحة الحساب",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
