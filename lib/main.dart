import 'package:flutter/material.dart';
import 'data/feeds_list.dart';
import 'services/user_service.dart';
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
                  UserService users = UserService(StorageService());
                  await users.addUser("testing2");
                  debugPrint('Users: ${await users.listUsers()}');
                },
                child: Text("Press me!"),
              ),
              TextButton(
                onPressed: () async {
                  UserService users = UserService(StorageService());
                  await users.removeUser("testing2");
                  debugPrint('Users: ${await users.listUsers()}');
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
