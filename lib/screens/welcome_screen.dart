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
  TextEditingController passwordController = TextEditingController();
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
    passwordController.dispose();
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
    String password = passwordController.text;
    if (name.isEmpty) return;
    if (password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Password required'))
      );
      return;
    }
    if (users.contains(name)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('"$name" already exists'))
      );
      return;
    }
    await userService.addUser(name, password);
    controller.clear();
    passwordController.clear();
    await loadUsers();
  }

  Future<void> loginFlow(String username) async {
    final entered = await showDialog<String>(
      context: context,
      builder: (ctx) {
        final pwCtrl = TextEditingController();
        return AlertDialog(
          title: Text('Password for "$username"'),
          content: TextField(
            controller: pwCtrl,
            obscureText: true,
            autofocus: true,
            decoration: InputDecoration(hintText: 'Password'),
            onSubmitted: (_) => Navigator.pop(ctx, pwCtrl.text),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Cancel')),
            ElevatedButton(onPressed: () => Navigator.pop(ctx, pwCtrl.text), child: Text('Log in')),
          ],
        );
      },
    );
    if (entered == null) return;
    final ok = await userService.verifyPassword(username, entered);
    if (!mounted) return;
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Wrong password'))
      );
      return;
    }
    await userService.selectUser(username);
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => HomeScreen(username: username, userService: userService),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Welcome')),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : SafeArea(
              top: false,
              child: Column(
                children: [
                  Expanded(
                    child: users.isEmpty
                        ? Center(child: Text('Create your first user below.'))
                        : ListView.builder(
                            itemCount: users.length,
                            itemBuilder: (_, i) => ListTile(
                              title: Text(users[i]),
                              onTap: () => loginFlow(users[i]),
                            ),
                          ),
                  ),
                  Row(
                    children: [
                      Expanded(child: TextField(controller: controller, decoration: InputDecoration(hintText: 'Username'))),
                      Expanded(child: TextField(controller: passwordController, obscureText: true, onSubmitted: (_) => addUser(), decoration: InputDecoration(hintText: 'Password'))),
                      ElevatedButton(onPressed: addUser, child: Text('Add user')),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
