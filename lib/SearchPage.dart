import 'package:flutter/material.dart';
class SearchPage extends StatelessWidget {
  final List<String> items = [
    "العنصر 1",
    "العنصر 2",
    "العنصر 3",
    "العنصر 4",
    "العنصر 5",
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Icon(Icons.label),
          title: Text(items[index]),
        );
      },
    );
  }
}
