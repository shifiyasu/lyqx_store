import 'package:injectable/injectable.dart';
import 'package:dio/dio.dart';
import 'network_service.dart';

@LazySingleton(as: NetworkService)
class NetworkImplService implements NetworkService {
  final Dio _dio;

  NetworkImplService(this._dio) {
    _dio.options = BaseOptions(
      baseUrl: 'https://fakestoreapi.com/',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
    );
  }

  @override
  Future<dynamic> get({
    required String url,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(url, queryParameters: queryParameters);
      return response.data;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<dynamic> post({
    required String url,
    Map<String, dynamic>? queryParameters,
    required dynamic data,
  }) async {
    try {
      final response = await _dio.post(
        url,
        data: data,
        queryParameters: queryParameters,
      );
      return response.data;
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
