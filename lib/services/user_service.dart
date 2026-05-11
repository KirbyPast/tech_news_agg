import "storage_service.dart";
class UserService {
  UserService(this.storage);
  StorageService storage;

  String? currentUser;
  String? get getCurrentUser => currentUser;

  Future<List<String>> listUsers() => storage.getUsers();

  Future<void> addUser(String username) async {
    final users = [...await storage.getUsers()];
    if(!users.contains(username)) {
      users.add(username);
      await storage.setUsers(users);
    }
  }

  Future<void> removeUser(String username) async{
    final users = [...await storage.getUsers()];
    users.remove(username);
    await storage.setUsers(users);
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