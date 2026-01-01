
import 'package:dio/dio.dart';

class DioManager {
  static final DioManager _instance = DioManager._internal();
  late Dio _dio;

  factory DioManager() {
    return _instance;
  }

  DioManager._internal() {
    _dio = Dio();
  }

  Dio get dio => _dio;
}
