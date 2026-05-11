import 'package:flutter/material.dart';
import 'data/feeds_list.dart';
import 'services/storage_service.dart';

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
        appBar: AppBar(
          title: const Text('TechNewsAgg'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                onPressed: () async {
                  StorageService storage = StorageService();
                  await storage.setUsers(['test']);
                  List<String> users = await storage.getUsers();
                  debugPrint('Users after set/get: $users');
                },
                child: Text("Press me!"),
              ),
              TextButton(
                onPressed: () async {
                  StorageService storage = StorageService();
                  List<String> users = await storage.getUsers();
                  debugPrint('Users: $users');
                },
                child: Text("Press me! (before the one above!)"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
