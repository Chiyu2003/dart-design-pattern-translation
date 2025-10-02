import 'json_data_provider.dart';
import 'xml_to_json_adapter.dart';
import 'user_service.dart';
import 'xml_data_source.dart';

void main() {
  // 遺留的 XML 資料源
  XmlDataSource xmlDataSource = XmlDataSource();
  
  // 使用 Adapter 將 XML 資料源適配成 JSON 介面
  JsonDataProvider jsonProvider = XmlToJsonAdapter(xmlDataSource);
  
  // 現有的業務邏輯完全不用改，但現在可以使用 XML 資料了！
  UserService userService = UserService(jsonProvider);
  
  print('=== 顯示單一使用者 ===');
  userService.displayUser(1);
  
  print('\n=== 顯示所有使用者 ===');
  userService.displayAllUsers();
}