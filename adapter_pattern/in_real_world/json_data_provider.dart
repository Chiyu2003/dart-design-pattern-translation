abstract class JsonDataProvider {
  Map<String, dynamic> getUserData(int userId);
  List<Map<String, dynamic>> getAllUsers();
}