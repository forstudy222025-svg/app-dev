import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int s1 = 0; // سبحان الله
  int s2 = 0; // الحمد لله
  int s3 = 0; // الله أكبر

  void incrementCounter(int index) {
    setState(() {
      if (index == 1) {
        s1 = (s1 < 33) ? s1 + 1 : 0;
      } else if (index == 2) {
        s2 = (s2 < 33) ? s2 + 1 : 0;
      } else if (index == 3) {
        s3 = (s3 < 34) ? s3 + 1 : 0; // الله أكبر تُقال 34 مرة
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("مسبحة إلكترونية"),
          centerTitle: true,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TasbeehCard(
                  title: "سبحان الله",
                  count: s1,
                  onPressed: () => incrementCounter(1),
                  color: Colors.blue,
                ),
                const SizedBox(height: 20),
                TasbeehCard(
                  title: "الحمد لله",
                  count: s2,
                  onPressed: () => incrementCounter(2),
                  color: Colors.green,
                ),
                const SizedBox(height: 20),
                TasbeehCard(
                  title: "الله أكبر",
                  count: s3,
                  onPressed: () => incrementCounter(3),
                  color: Colors.orange,
                ),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      s1 = 0;
                      s2 = 0;
                      s3 = 0;
                    });
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text("إعادة التعيين"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TasbeehCard extends StatelessWidget {
  final String title;
  final int count;
  final VoidCallback onPressed;
  final Color color;

  const TasbeehCard({
    super.key,
    required this.title,
    required this.count,
    required this.onPressed,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color, width: 2),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color),
          ),
          const SizedBox(height: 10),
          Text(
            "$count",
            style: TextStyle(fontSize: 30, color: color, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(backgroundColor: color),
            child: const Text("+", style: TextStyle(fontSize: 20)),
          ),
        ],
      ),
    );
  }
}
