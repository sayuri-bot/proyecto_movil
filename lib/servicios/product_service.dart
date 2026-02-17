
import 'package:procafes/modelo/produc_model.dart';
import 'package:procafes/utils/api_client.dart';

class ProductService {
  int nextPage = 0; 
  final int limit = 10;

  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await ApiClient.dummy.get(
        '/products/category/groceries',
        queryParameters: {
          'limit': limit,
          'skip': nextPage,
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['products'] ?? [];

        nextPage += limit;

        return data
            .map((json) => ProductModel.fromJson(json))
            .toList();
      } else {
        throw Exception("Error en respuesta del servidor");
      }
    } catch (e) {
      print("ERROR PRODUCTOS: $e");
      throw Exception("Error cargando productos.");
    }
  }

 
  void resetPagination() {
    nextPage = 0;
  }
}
