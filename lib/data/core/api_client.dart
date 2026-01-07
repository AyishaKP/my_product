import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:my_product/data/core/api_constants.dart';
import 'package:my_product/data/core/fake_api_service.dart';

/// Dio client setup for API calls
@lazySingleton
class ApiClient {
  ApiClient(this._fakeApiService) {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Add interceptors for logging (optional)
    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
      ),
    );
  }

  final FakeApiService _fakeApiService;
  late final Dio _dio;

  /// Get the Dio instance
  Dio get dio => _dio;

  /// Login using fake API service
  Future<Response<dynamic>> login({
    required String username,
    required String password,
  }) async {
    // Use fake API service instead of real HTTP call
    try {
      final response = await _fakeApiService.login(
        username: username,
        password: password,
      );
      return Response<dynamic>(
        data: response,
        statusCode: 200,
        requestOptions: RequestOptions(path: ApiConstants.loginEndpoint),
      );
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.loginEndpoint),
        error: e,
      );
    }
  }
}
