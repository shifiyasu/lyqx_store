abstract class NetworkService {
  Future<dynamic> get({
    required String url,
    Map<String, dynamic>? queryParameters,
  });

  Future<dynamic> post({
    required String url,
    Map<String, dynamic>? queryParameters,
    required dynamic data,
  });
}
