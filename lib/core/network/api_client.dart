import 'package:dio/dio.dart';

import 'package:environment/core/network/api_service.dart';

abstract interface class ApiClient {
  Future<Response<T>?> get<T>(
    String path, {
    String? languageCode,
    Map<String, dynamic> queryParameters,
  });

  Future<Response<T>?> post<T>(
    String path, {
    String? languageCode,
    String? contentType,
    Map<String, dynamic> body,
    Map<String, dynamic> queryParameters,
    bool isJson,
  });
}

class DioApiClient implements ApiClient {
  @override
  Future<Response<T>?> get<T>(
    String path, {
    String? languageCode,
    Map<String, dynamic> queryParameters = const {},
  }) {
    return ApiService.getApi<T>(
      path,
      languageCode: languageCode,
      queryParameters: queryParameters,
    );
  }

  @override
  Future<Response<T>?> post<T>(
    String path, {
    String? languageCode,
    String? contentType,
    Map<String, dynamic> body = const {},
    Map<String, dynamic> queryParameters = const {},
    bool isJson = true,
  }) {
    return ApiService.postApi<T>(
      path,
      languageCode: languageCode,
      contentType: contentType,
      body: body,
      queryParameters: queryParameters,
      isJson: isJson,
    );
  }
}
