import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  final String passedText;

  SecondPage({required this.passedText});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('الصفحة الثانية'),
      ),
      body: Center(
        child: Text(
          'النص الممرر: $passedText',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}