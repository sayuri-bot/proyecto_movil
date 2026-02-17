import 'package:dio/dio.dart';
import 'package:procafes/utils/api_client.dart';

class PersonService {
  final Dio _dio = WebhookSiteClient.dio;

  Future<dynamic> save(String usuario, String contrasena) async {
    try {
      final response = await _dio.post("", data: {
        "usuario": usuario,
        "contrasena": contrasena});
      // Extraido la data de json
      return response.data;
    } catch (e) {
      throw Exception("Error cargando guardando data.");
    }
  }
}
