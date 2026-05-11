import 'package:flutter/material.dart';
import '../services/user_service.dart';
import '../services/storage_service.dart';
import 'home_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});
  @override
  State<WelcomeScreen> createState() => WelcomeScreenState();
}

class WelcomeScreenState extends State<WelcomeScreen> {
  UserService userService = UserService(StorageService());
  TextEditingController controller = TextEditingController();
  List<String> users = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> loadUsers() async {
    List<String> result = await userService.listUsers();
    setState(() {
      users = result;
      loading = false;
    });
  }

  Future<void> addUser() async {
    String name = controller.text.trim();
    if (name.isEmpty) return;
    if (users.contains(name)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('"$name" already exists'))
      );
      return;
    }
    await userService.addUser(name);
    controller.clear();
    await loadUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Welcome')),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Expanded(
                  child: users.isEmpty
                      ? Center(child: Text('Create your first user below.'))
                      : ListView.builder(
                          itemCount: users.length,
                          itemBuilder: (_, i) => ListTile(
                            title: Text(users[i]),
                            onTap: () async {await userService.selectUser(users[i]);
                              if (context.mounted) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => HomeScreen(username: users[i], userService: userService),
                                  ),
                                );
                              }},
                          ),
                        ),
                ),
                Row(
                  children: [
                    Expanded(child: TextField(controller: controller, onSubmitted: (_) => addUser(), decoration: InputDecoration(hintText: 'Username'))),
                    ElevatedButton(onPressed: addUser, child: Text('Add user')),
                    ElevatedButton(
                            onPressed: () async {
                              await StorageService().setUsers([]);
                              loadUsers();
                            },
                            child: Text('Clear users'),
                          ),
                  ],
                ),
              ],
            ),
    );
  }
}
