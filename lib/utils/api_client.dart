import 'package:dio/dio.dart';

class ApiClient {

  // Cliente para DummyJSON
  static final Dio dummy = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com',
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      }));
}
  // Cliente para Webhook.site
class WebhookSiteClient {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl:'https://webhook.site/5c21e3f2-8976-4fdc-8535-97e3d918a363',
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );
}