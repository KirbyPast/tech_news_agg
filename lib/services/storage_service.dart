import 'package:shared_preferences/shared_preferences.dart';
class StorageService {
  static const kUsers = 'users';
  static const kCurrentUser = 'current_user';
  static String subsKey(String username) => 'subscriptions_$username';
  static String passwordKey(String username) => 'password_$username';

  Future<List<String>> getUsers() async {
    final p = await SharedPreferences.getInstance();
    return p.getStringList(kUsers) ?? [];
  }

  Future<void> setUsers(List<String> users) async {
    final p = await SharedPreferences.getInstance();
    await p.setStringList(kUsers, users);
  }

  Future <String?> getCurrentUser() async {
    final p = await SharedPreferences.getInstance();
    return p.getString(kCurrentUser);
  }

  Future <void> setCurrentUser(String? username) async{
    final p = await SharedPreferences.getInstance();
    if(username == null){
      await p.remove(kCurrentUser);
    }
    else{
      await p.setString(kCurrentUser, username);
    }
  }

  Future<List<String>> getSubscriptions(String username) async {
    final p = await SharedPreferences.getInstance();
    return p.getStringList(subsKey(username)) ?? [];
  }

  Future <void> setSubscriptions(String username, List<String> feedIds) async {
    final p = await SharedPreferences.getInstance();
    await p.setStringList(subsKey(username), feedIds);
  }

  Future<String?> getPasswordHash(String username) async {
    final p = await SharedPreferences.getInstance();
    return p.getString(passwordKey(username));
  }

  Future<void> setPasswordHash(String username, String hash) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(passwordKey(username), hash);
  }

  Future<void> removePasswordHash(String username) async {
    final p = await SharedPreferences.getInstance();
    await p.remove(passwordKey(username));
  }
}
