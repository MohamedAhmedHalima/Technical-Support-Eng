import 'dart:io';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';

class ApiErrorHandler {
  static ApiException handleDioError(DioException error) {
    if (error.error is ApiException) {
      return error.error as ApiException;
    }

    if (error.error is SocketException ||
        error.type == DioExceptionType.connectionError) {
      return const NoInternetException();
    }

    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return const ApiTimeoutException();
    }

    return handleStatusCode(error.response?.statusCode);
  }

  static ApiException handleStatusCode(int? statusCode) {
    if (statusCode == 401) {
      return const UnauthorizedException();
    }

    if (statusCode != null && statusCode >= 500) {
      return ServerException(statusCode: statusCode);
    }

    if (statusCode != null) {
      return BadResponseException(statusCode: statusCode);
    }

    return const UnknownApiException();
  }
}

abstract class ApiException implements Exception {
  final String messageKey;
  final int? statusCode;

  const ApiException(this.messageKey, {this.statusCode});

  String get message => messageKey.tr();

  @override
  String toString() => message;
}

class NoInternetException extends ApiException {
  const NoInternetException() : super('errors.noInternet');
}

class UnauthorizedException extends ApiException {
  const UnauthorizedException() : super('errors.sessionExpired', statusCode: 401);
}

class ApiTimeoutException extends ApiException {
  const ApiTimeoutException() : super('errors.timeout');
}

class ServerException extends ApiException {
  const ServerException({int? statusCode})
      : super('errors.server', statusCode: statusCode);
}

class BadResponseException extends ApiException {
  const BadResponseException({int? statusCode})
      : super('errors.badRequest', statusCode: statusCode);
}

class UnknownApiException extends ApiException {
  const UnknownApiException() : super('errors.unknown');
}
