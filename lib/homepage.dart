import 'package:flutter/material.dart';
class HomePage extends StatefulWidget {
@override
_HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController text1 = TextEditingController();
  TextEditingController text2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            controller: text1,
            decoration: InputDecoration(border: OutlineInputBorder(), hintText: "أدخل نص"),
          ),
          SizedBox(height: 20),
          TextField(
            controller: text2,
            decoration: InputDecoration(border: OutlineInputBorder(), hintText: "الناتج يظهر هنا"),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              setState(() {
                text2.text = text1.text;
              });
            },
            child: Text("طباعة النص"),
          ),
        ],
      ),
    );
  }
}
