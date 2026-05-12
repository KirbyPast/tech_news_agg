import "dart:convert";
import "package:crypto/crypto.dart";
import "storage_service.dart";

class UserService {
  UserService(this.storage);
  StorageService storage;

  String? currentUser;
  String? get getCurrentUser => currentUser;

  static String hashPassword(String password) {
    return sha256.convert(utf8.encode(password)).toString();
  }

  Future<List<String>> listUsers() => storage.getUsers();

  Future<void> addUser(String username, String password) async {
    final users = [...await storage.getUsers()];
    if(!users.contains(username)) {
      users.add(username);
      await storage.setUsers(users);
      await storage.setPasswordHash(username, hashPassword(password));
    }
  }

  Future<bool> verifyPassword(String username, String password) async {
    final stored = await storage.getPasswordHash(username);
    if (stored == null) return false;
    return stored == hashPassword(password);
  }

  Future<void> removeUser(String username) async{
    final users = [...await storage.getUsers()];
    users.remove(username);
    await storage.setUsers(users);
    await storage.removePasswordHash(username);
  }

  Future<void> selectUser(String username) async {
    currentUser = username;
    await storage.setCurrentUser(username);
  }

  Future<void> logout() async {
    currentUser = null;
    await storage.setCurrentUser(null);
  }

}
