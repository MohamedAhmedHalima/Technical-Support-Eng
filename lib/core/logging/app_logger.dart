import 'package:flutter/foundation.dart';

class AppLogger {
  AppLogger._();

  static const _redactedValue = '***';
  static const _sensitiveKeys = {
    'authorization',
    'cookie',
    'password',
    'secret',
    'token',
    'apikey',
    'api_key',
  };

  static void debug(String message, {Map<String, Object?>? metadata}) {
    _write('DEBUG', message, metadata: metadata);
  }

  static void warning(String message, {Map<String, Object?>? metadata}) {
    _write('WARNING', message, metadata: metadata);
  }

  static void error(
    String message, {
    Map<String, Object?>? metadata,
    StackTrace? stackTrace,
  }) {
    _write('ERROR', message, metadata: metadata);
    if (kDebugMode && stackTrace != null) {
      debugPrint(stackTrace.toString());
    }
  }

  @visibleForTesting
  static Map<String, Object?> sanitizeMetadata(Map<String, Object?> metadata) {
    return metadata.map(
      (key, value) => MapEntry(key, _sanitizeValue(key, value)),
    );
  }

  static Object? _sanitizeValue(String key, Object? value) {
    if (_sensitiveKeys.contains(key.toLowerCase())) return _redactedValue;

    if (value is Map<String, Object?>) return sanitizeMetadata(value);
    if (value is List<Object?>) {
      return value.map((item) {
        if (item is Map<String, Object?>) return sanitizeMetadata(item);
        return item;
      }).toList();
    }

    return value;
  }

  static void _write(
    String level,
    String message, {
    Map<String, Object?>? metadata,
  }) {
    if (!kDebugMode) return;

    final context = metadata == null || metadata.isEmpty
        ? ''
        : ' | ${sanitizeMetadata(metadata)}';
    debugPrint('[$level] $message$context');
  }
}
