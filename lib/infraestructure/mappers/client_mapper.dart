/// Mapeador de objetos de cliente a entidades de dominio.
class ClientMapper {
  ClientMapper._();

  static Map<String, dynamic> fileToClient(Map<String, dynamic> data) {
    return {
      'id': data['id']?.toString() ?? '',
      'name': data['name'] ?? '',
      'email': data['email'] ?? '',
      'createdAt': data['createdAt'] ?? '',
    };
  }

  static List<Map<String, dynamic>> fileToClientList(
    List<Map<String, dynamic>> dataList,
  ) {
    return dataList.map((data) => fileToClient(data)).toList();
  }
}
