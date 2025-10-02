import 'json_data_provider.dart';
import 'xml_data_source.dart';

// Adapter: 將 XML 資料源適配成 JSON 介面
class XmlToJsonAdapter implements JsonDataProvider {
  final XmlDataSource xmlDataSource;

  XmlToJsonAdapter(this.xmlDataSource);

  @override
  Map<String, dynamic> getUserData(int userId) {
    String xmlData = xmlDataSource.getUserXml(userId);
    return _parseUserXmlToJson(xmlData);
  }

  @override
  List<Map<String, dynamic>> getAllUsers() {
    String xmlData = xmlDataSource.getAllUsersXml();
    return _parseUsersXmlToJson(xmlData);
  }

  // 私有方法：將單個使用者 XML 轉換為 JSON
  Map<String, dynamic> _parseUserXmlToJson(String xml) {
    // 簡化的 XML 解析（實際應用中會使用專門的 XML 解析庫）
    RegExp idRegex = RegExp(r'<id>(\d+)</id>');
    RegExp nameRegex = RegExp(r'<name>(.*?)</name>');
    RegExp emailRegex = RegExp(r'<email>(.*?)</email>');
    RegExp ageRegex = RegExp(r'<age>(\d+)</age>');

    return {
      'id': int.parse(idRegex.firstMatch(xml)?.group(1) ?? '0'),
      'name': nameRegex.firstMatch(xml)?.group(1) ?? '',
      'email': emailRegex.firstMatch(xml)?.group(1) ?? '',
      'age': int.parse(ageRegex.firstMatch(xml)?.group(1) ?? '0'),
    };
  }

  // 私有方法：將多個使用者 XML 轉換為 JSON 列表
  List<Map<String, dynamic>> _parseUsersXmlToJson(String xml) {
    List<Map<String, dynamic>> users = [];
    RegExp userRegex = RegExp(r'<user>(.*?)</user>', dotAll: true);

    for (RegExpMatch match in userRegex.allMatches(xml)) {
      String userXml = '<user>${match.group(1)}</user>';
      users.add(_parseUserXmlToJson(userXml));
    }

    return users;
  }
}
