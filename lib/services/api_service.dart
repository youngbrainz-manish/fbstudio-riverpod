import 'package:dio/dio.dart';
import 'package:myapp/services/api_endpoints.dart';
import 'package:myapp/services/dio_manager.dart';

class ApiService {
  final Dio _dio = DioManager().dio;

  Future<Response> getTopHeadlines({String? category}) async {
    try {
      return await _dio.get(
        ApiEndpoints.topHeadlines,
        queryParameters: {
          'country': 'us',
          'apiKey':
              'b4e3ca14db5b45d494979c50f30bd6eb', //TODO: Replace with your API key
          if (category != null && category != 'All')
            'category': category.toLowerCase(),
        },
      );
    } catch (e) {
      rethrow;
    }
  }
}
