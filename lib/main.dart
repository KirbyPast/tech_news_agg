import 'package:flutter/material.dart';

void main() {
  runApp(const TechNewsAggApp());
}


class TechNewsAggApp extends StatelessWidget {
  const TechNewsAggApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TechNewsAgg', 
      home: Scaffold(
        appBar: AppBar(title: const Text('TechNewsAgg')),
        body: const Center(child: Text('Hello, TechNewsAgg!')),
        ),
      );
  }
}