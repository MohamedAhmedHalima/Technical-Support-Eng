import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:environment/core/logging/app_logger.dart';
import 'package:environment/core/storage/cache_helper.dart';
import 'package:environment/core/session/session_expiry_notifier.dart';
import 'api_service_exception.dart';
import '../config/app_config.dart';

class ApiService {

  static final Dio _dio = _createDio();

  static Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.getAppBaseUrl(),
        connectTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );
    dio.interceptors.add(_interceptor);

    return dio;
  }
  //for production
  // static final Dio _dio = Dio(
  //   BaseOptions(
  //     baseUrl: AppConfig.getAppBaseUrl(),
  //    // connectTimeout: const Duration(seconds: 30),
  //    // receiveTimeout: const Duration(seconds: 30),
  //    // sendTimeout: const Duration(seconds: 30),
  //   ),
  //
  // )..interceptors.add(_interceptor);

  static final InterceptorsWrapper _interceptor = InterceptorsWrapper(
    onRequest: (options, handler) {
      final token = CacheHelper.accessToken;

      if (token != null && token.isNotEmpty) {
        options.headers[authorizationParameter] = '$bearer $token';
      }

      options.headers['LanguageCode'] ??= 'En';
      options.headers['Platform'] ??= 'Mobile';
      AppLogger.debug(
        'API request',
        metadata: {'method': options.method, 'path': options.path},
      );

      return handler.next(options);
    },

    onResponse: (response, handler) {
      AppLogger.debug(
        'API response',
        metadata: {
          'statusCode': response.statusCode,
          'path': response.requestOptions.path,
        },
      );

      if (response.statusCode == 401) {
        SessionExpiryNotifier.notifyExpired();

        return handler.reject(
          DioException(
            requestOptions: response.requestOptions,
            response: response,
            type: DioExceptionType.badResponse,
            error: const UnauthorizedException(),
          ),
        );
      }

      return handler.next(response);
    },

    onError: (DioException error, handler) {
      final apiException = ApiErrorHandler.handleDioError(error);

      if (apiException is UnauthorizedException) {
        SessionExpiryNotifier.notifyExpired();
      }

      return handler.reject(
        DioException(
          requestOptions: error.requestOptions,
          response: error.response,
          type: error.type,
          error: apiException,
          message: apiException.message,
        ),
      );
    },
  );

  static Future<Response<T>?> getApi<T>(
      String path, {
        String? languageCode,
        Map<String, dynamic> queryParameters = const <String, dynamic>{},
      }) async {
    return _safeRequest<T>(() {
      return _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: Options(
          headers: {
            'LanguageCode': languageCode ?? 'En',
            'Platform': 'Mobile',
          },
          validateStatus: _validateStatus,
        ),
      );
    });
  }

  static Future<Response<T>?> postApi<T>(
      String path, {
        String? languageCode,
        String? contentType,
        Map<String, dynamic> body = const <String, dynamic>{},
        Map<String, dynamic> queryParameters = const <String, dynamic>{},
        bool isJson = true,
      }) async {
    return _safeRequest<T>(() {
      return _dio.post<T>(
        path,
        queryParameters: queryParameters,
        data: body,
        options: Options(
          headers: {
            'LanguageCode': languageCode ?? 'En',
            'Platform': 'Mobile',
          },
          validateStatus: _validateStatus,
          contentType: contentType ?? (isJson ? jsonType : urlEncodedType),
        ),
      );
    });
  }

  static Future<Response<T>?> postFileWithBody<T>(
      String path, {
        Map<String, dynamic> body = const <String, dynamic>{},
        String? filesName,
        String? languageCode,
        String? contentType,
        File? file,
      }) async {
    return _safeRequest<T>(() async {
      final formData = FormData();

      body.forEach((key, value) {
        if (value != null) {
          formData.fields.add(
            MapEntry(key, value.toString()),
          );
        }
      });

      if (file != null) {
        final fileName = file.path.split('/').last;

        formData.files.add(
          MapEntry(
            filesName ?? 'file',
            await MultipartFile.fromFile(
              file.path,
              filename: fileName,
            ),
          ),
        );
      }

      return _dio.post<T>(
        path,
        data: formData,
        options: Options(
          headers: {
            'LanguageCode': languageCode ?? 'En',
            'Platform': 'Mobile',
          },
          validateStatus: _validateStatus,
          contentType: contentType ?? Headers.multipartFormDataContentType,
        ),
      );
    });
  }

  static Future<Response<T>?> postMultiFileWithBody<T>(
      String path, {
        Map<String, dynamic> body = const <String, dynamic>{},
        String? filesName,
        String? languageCode,
        String? contentType,
        List<File>? files,
      }) async {
    return _safeRequest<T>(() async {
      final formData = FormData();

      body.forEach((key, value) {
        if (value != null) {
          formData.fields.add(
            MapEntry(key, value.toString()),
          );
        }
      });

      if (files != null && files.isNotEmpty) {
        for (final file in files) {
          final fileName = file.path.split('/').last;

          formData.files.add(
            MapEntry(
              filesName ?? 'files',
              await MultipartFile.fromFile(
                file.path,
                filename: fileName,
              ),
            ),
          );
        }
      }

      return _dio.post<T>(
        path,
        data: formData,
        options: Options(
          headers: {
            'LanguageCode': languageCode ?? 'En',
            'Platform': 'Mobile',
          },
          validateStatus: _validateStatus,
          contentType: contentType ?? Headers.multipartFormDataContentType,
        ),
      );
    });
  }

  static Future<Response<T>?> _safeRequest<T>(
      Future<Response<T>> Function() request,
      ) async {
    try {
      return await request();
    } on DioException catch (e) {
      final apiException = ApiErrorHandler.handleDioError(e);
      AppLogger.warning('API request failed');

      throw apiException;
    } on ApiException {
      AppLogger.warning('API request failed');

      rethrow;
    } on SocketException {
      AppLogger.warning('API socket error');

      throw const NoInternetException();
    } on TimeoutException {
      AppLogger.warning('API timeout');

      throw const ApiTimeoutException();
    } catch (e) {
      AppLogger.error(
        'Unexpected API error',
        metadata: {'errorType': e.runtimeType.toString()},
      );
      throw const UnknownApiException();
    }
  }

  static bool _validateStatus(int? status) {
    if (status == null) return false;

    // خلي 400 و 404 يرجعوا Response عادي لو انت بتتعامل معاهم في Bloc
    // لكن 500 يروح onError
    return status < internalServerErrorCode;
  }

  static void updateToken(String? newToken) {
    if (newToken != null && newToken.isNotEmpty) {
      _dio.options.headers[authorizationParameter] = '$bearer $newToken';
    } else {
      _dio.options.headers.remove(authorizationParameter);
    }
  }

}

/* -------------------------------------------------------------------------- */
/*                                Constants                                   */
/* -------------------------------------------------------------------------- */

const String bearer = 'Bearer';
const String authorizationParameter = 'Authorization';

const int internalServerErrorCode = 500;

const String jsonType = 'application/json';
const String urlEncodedType = 'application/x-www-form-urlencoded';

