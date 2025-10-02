class XmlDataSource {
  String getUserXml(int userId) {
    // 模擬從舊系統取得 XML 資料
    return '''
    <user>
      <id>$userId</id>
      <name>John Doe</name>
      <email>john@example.com</email>
      <age>30</age>
    </user>
    ''';
  }
  
  String getAllUsersXml() {
    return '''
    <users>
      <user>
        <id>1</id>
        <name>John Doe</name>
        <email>john@example.com</email>
        <age>30</age>
      </user>
      <user>
        <id>2</id>
        <name>Jane Smith</name>
        <email>jane@example.com</email>
        <age>25</age>
      </user>
    </users>
    ''';
  }
}