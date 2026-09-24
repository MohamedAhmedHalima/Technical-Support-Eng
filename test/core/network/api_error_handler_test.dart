import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:environment/core/network/api_service_exception.dart';

void main() {
  final requestOptions = RequestOptions(path: '/test');

  test('maps a socket error to no internet', () {
    final exception = ApiErrorHandler.handleDioError(
      DioException(
        requestOptions: requestOptions,
        error: const SocketException('No connection'),
      ),
    );

    expect(exception, isA<NoInternetException>());
    expect(exception.messageKey, 'errors.noInternet');
  });

  test('maps a timeout to timeout error', () {
    final exception = ApiErrorHandler.handleDioError(
      DioException(
        requestOptions: requestOptions,
        type: DioExceptionType.connectionTimeout,
      ),
    );

    expect(exception, isA<ApiTimeoutException>());
    expect(exception.messageKey, 'errors.timeout');
  });

  test('maps HTTP status codes to the expected errors', () {
    expect(
      ApiErrorHandler.handleStatusCode(401),
      isA<UnauthorizedException>(),
    );
    expect(
      ApiErrorHandler.handleStatusCode(400),
      isA<BadResponseException>(),
    );
    expect(
      ApiErrorHandler.handleStatusCode(500),
      isA<ServerException>(),
    );
  });
}
