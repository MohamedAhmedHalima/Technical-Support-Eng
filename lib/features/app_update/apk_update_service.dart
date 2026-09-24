import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

class ApkUpdateService {
  static const MethodChannel _channel = MethodChannel('app_updater');

  final Dio _dio = Dio();

  Future<String> downloadApk({
    required String apkUrl,
    required void Function(double progress) onProgress,
  }) async {
    final dir = await getExternalCacheDirectories();
    final saveDir = dir?.first ?? await getTemporaryDirectory();

    final apkPath = '${saveDir.path}/inspection_update.apk';

    final file = File(apkPath);

    if (await file.exists()) {
      await file.delete();
    }

    await _dio.download(
      apkUrl,
      apkPath,
      onReceiveProgress: (received, total) {
        if (total > 0) {
          final progress = received / total;
          onProgress(progress);
        }
      },
      options: Options(
        followRedirects: true,
        responseType: ResponseType.bytes,
      ),
    );

    return apkPath;
  }

  Future<bool> installApk(String apkPath) async {
    final result = await _channel.invokeMethod<bool>(
      'installApk',
      {
        'apkPath': apkPath,
      },
    );

    return result ?? false;
  }
}