import 'package:flutter/material.dart';

class AddEntryScreen extends StatelessWidget {
  final String type;
  const AddEntryScreen({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add: $type')),
      body: Center(child: Text('Add new $type')),
    );
  }
}
