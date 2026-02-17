import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AlertService {
  static const String _baseUrl = 'http://localhost:8000/api/alertas'; 

  static Future<List<Map<String, dynamic>>> getAlerts() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token') ?? '';

      final response = await Dio().get(
        _baseUrl,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token', 
          },
        ),
      );

      if (response.statusCode == 200) {
        // Retorna los datos obtenidos del servidor
        return List<Map<String, dynamic>>.from(response.data);
      } else {
        throw Exception("Error al obtener las alertas.");
      }
    } catch (e) {
      throw Exception("Error al conectar con el servidor: $e");
    }
  }
}
