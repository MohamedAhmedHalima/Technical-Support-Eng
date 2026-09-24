import 'dart:io';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:environment/core/logging/app_logger.dart';
import 'package:environment/features/auth/login/data/models/error_model.dart';
import 'api_service_exception.dart';

class BlocHelper {
  String _extractErrorMessage(dynamic data) {
    try {
      if (data is Map<String, dynamic>) {
        final model = ErrorModel.fromJson(data);
        return model.message ?? 'errors.unknown'.tr();
      }

      if (data is String && data.trim().isNotEmpty) {
        return data;
      }

      return 'errors.unknown'.tr();
    } catch (_) {
      return 'errors.unknown'.tr();
    }
  }

  String _dioErrorMessage(DioException error) {
    try {
      if (error.error is ApiException) {
        return (error.error as ApiException).message;
      }

      final data = error.response?.data;

      if (data is Map<String, dynamic>) {
        final model = ErrorModel.fromJson(data);
        final message = model.message;

        if (message != null && message.isNotEmpty) return message;

        if (data['message'] is String) return data['message'] as String;
        if (data['Message'] is String) return data['Message'] as String;
        if (data['error'] is String) return data['error'] as String;
        if (data['title'] is String) return data['title'] as String;
      }

      if (data is String && data.trim().isNotEmpty) {
        return data;
      }
    } catch (_) {}

    return error.message ?? 'errors.unknown'.tr();
  }

  bool _isNoInternetError(Object error) {
    if (error is NoInternetException || error is SocketException) {
      return true;
    }

    if (error is DioException) {
      return error.error is NoInternetException ||
          error.error is SocketException ||
          error.type == DioExceptionType.connectionError;
    }

    return false;
  }

  String _getErrorMessage(Object error) {
    if (error is ApiException) {
      return error.message;
    }

    if (error is DioException) {
      return _dioErrorMessage(error);
    }

    if (error is SocketException) {
      return 'errors.noInternet'.tr();
    }

    return 'errors.unknown'.tr();
  }

  Future<void> handleRequest<S>({
    required Future<Response<dynamic>?> Function() request,
    required Emitter<S> emit,
    required S loadingState,
    required S Function(String error) failedState,
    required S successState,
    S Function(String error)? noInternetState,
    Future<void> Function(Response response)? onSuccess,
  }) async {
    emit(loadingState);

    try {
      final response = await request();

      final statusCode = response?.statusCode ?? 0;
      if (response != null && statusCode >= 200 && statusCode < 300) {
        if (onSuccess != null) {
          await onSuccess(response);
        }

        emit(successState);
      } else {
        emit(failedState(_extractErrorMessage(response?.data)));
      }
    } catch (error, stackTrace) {
      if (_isNoInternetError(error)) {
        final message = 'errors.noInternet'.tr();
        emit(noInternetState?.call(message) ?? failedState(message));
        return;
      }

      if (kDebugMode) {
        AppLogger.error(
          'Unexpected error in BlocHelper',
          metadata: {'errorType': error.runtimeType.toString()},
          stackTrace: stackTrace,
        );
      }

      emit(failedState(_getErrorMessage(error)));
    }
  }

  Future<void> handleRequestWithData<S, T>({
    required Future<Response<dynamic>?> Function() request,
    required T Function(dynamic data) mapData,
    required Emitter<S> emit,
    required S loadingState,
    required S Function(String error) failedState,
    required S Function(T data) successState,
    S Function(String error)? noInternetState,
    Future<void> Function(Response response)? onSuccess,
    T Function()? emptyData,
  }) async {
    emit(loadingState);

    try {
      final response = await request();
      final statusCode = response?.statusCode ?? 0;

      if (response != null && statusCode >= 200 && statusCode < 300) {
        if (onSuccess != null) {
          await onSuccess(response);
        }

        if (statusCode == 204) {
          if (emptyData == null) {
            emit(failedState('errors.noData'.tr()));
            return;
          }

          emit(successState(emptyData()));
          return;
        }

        emit(successState(mapData(response.data)));
        return;
      }

      emit(failedState(_extractErrorMessage(response?.data)));
    } catch (error, stackTrace) {
      if (_isNoInternetError(error)) {
        final message = 'errors.noInternet'.tr();
        emit(noInternetState?.call(message) ?? failedState(message));
        return;
      }

      if (kDebugMode) {
        AppLogger.error(
          'Unexpected error in BlocHelper.withData',
          metadata: {'errorType': error.runtimeType.toString()},
          stackTrace: stackTrace,
        );
      }

      emit(failedState(_getErrorMessage(error)));
    }
  }
}
