import 'json_data_provider.dart';

// 現有的業務邏輯，期望使用 JSON 格式
class UserService {
  final JsonDataProvider dataProvider;
  
  UserService(this.dataProvider);
  
  void displayUser(int userId) {
    Map<String, dynamic> userData = dataProvider.getUserData(userId);
    print('使用者資訊:');
    print('ID: ${userData['id']}');
    print('姓名: ${userData['name']}');
    print('Email: ${userData['email']}');
    print('年齡: ${userData['age']}');
  }
  
  void displayAllUsers() {
    List<Map<String, dynamic>> users = dataProvider.getAllUsers();
    print('所有使用者:');
    for (var user in users) {
      print('${user['id']}: ${user['name']} (${user['email']})');
    }
  }
}