import 'dart:convert';

import 'package:environment/core/storage/hive/hive_db_key.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

class HiveDBHelper {
  static Box get _box {
    if (!Hive.isBoxOpen(HiveDBKey.dbName)) {
      throw Exception(
        'Hive box is not open. Call Hive.openBox(${HiveDBKey.dbName}) first.',
      );
    }

    return Hive.box(HiveDBKey.dbName);
  }

  // /// لازم تتنده في main أو قبل الاستخدام
  // static Future<void> init() async {
  //   if (!Hive.isBoxOpen(HiveDBKey.dbName)) {
  //     await Hive.openBox(HiveDBKey.dbName);
  //   }
  // }

  /// بيحول أي Map keys لـ String ويخلي الداتا JSON safe
  static dynamic _makeJsonSafe(dynamic value) {
    if (value == null ||
        value is String ||
        value is int ||
        value is double ||
        value is bool) {
      return value;
    }

    if (value is DateTime) {
      return value.toIso8601String();
    }

    if (value is List) {
      return value.map(_makeJsonSafe).toList();
    }

    if (value is Map) {
      return value.map(
            (key, val) => MapEntry(
          key.toString(),
          _makeJsonSafe(val),
        ),
      );
    }

    return value.toString();
  }

  /// حفظ model واحد كامل
  static Future<void> saveModel({
    required String key,
    required Map<String, dynamic> json,
  }) async {
    final safeJson = _makeJsonSafe(json);

    await _box.put(key, jsonEncode(safeJson));
  }

  /// قراءة model واحد كامل
  static Map<String, dynamic>? getModel({
    required String key,
  }) {
    final data = _box.get(key);

    if (data == null) return null;

    final decoded = jsonDecode(data as String);

    if (decoded is! Map) return null;

    return Map<String, dynamic>.from(decoded);
  }

  /// حفظ List من models
  static Future<void> saveList<T>({
    required String key,
    required List<T> list,
    required Map<String, dynamic> Function(T item) toJson,
  }) async {
    final jsonList = list.map((item) {
      return _makeJsonSafe(toJson(item));
    }).toList();

    await _box.put(key, jsonEncode(jsonList));
  }

  /// قراءة List من models
  static List<T> getList<T>({
    required String key,
    required T Function(Map<String, dynamic> json) fromJson,
  }) {
    final data = _box.get(key);

    if (data == null) return [];

    final decoded = jsonDecode(data as String);

    if (decoded is! List) return [];

    return decoded.map((item) {
      return fromJson(
        Map<String, dynamic>.from(item as Map),
      );
    }).toList();
  }

  /// إضافة item على List محفوظة
  ///
  static Future<void> addOrReplaceItemInList<T>({
    required String key,
    required T item,
    required Map<String, dynamic> Function(T item) toJson,
    String idFieldName = 'id',
  }) async {
    final data = _box.get(key);

    List currentList = [];

    if (data != null) {
      final decoded = jsonDecode(data as String);

      if (decoded is List) {
        currentList = decoded;
      } else if (decoded is Map) {
        currentList = [decoded];
      }
    }

    final newItemJson = _makeJsonSafe(toJson(item));
    final newItemMap = Map<String, dynamic>.from(newItemJson as Map);

    final newItemId = newItemMap[idFieldName];

    final index = currentList.indexWhere((oldItem) {
      final oldMap = Map<String, dynamic>.from(oldItem as Map);

      return oldMap[idFieldName]?.toString() == newItemId?.toString();
    });

    if (index == -1) {
      currentList.add(newItemMap);
    } else {
      currentList[index] = newItemMap;
    }

    await _box.put(key, jsonEncode(currentList));
  }
  /// إضافة item على List محفوظة
  static Future<void> addItemToList<T>({
    required String key,
    required T item,
    required Map<String, dynamic> Function(T item) toJson,
  }) async {
    final data = _box.get(key);

    final List currentList =
    data == null ? [] : jsonDecode(data as String) as List;

    currentList.add(
      _makeJsonSafe(toJson(item)),
    );

    await _box.put(key, jsonEncode(currentList));
  }
  static Future<void> upsertItemInListById<T>({
    required String key,
    required dynamic id,
    required T newItem,
    required Map<String, dynamic> Function(T item) toJson,
    String idFieldName = 'id',
  }) async {
    final data = _box.get(key);

    List list = [];

    if (data != null) {
      list = jsonDecode(data as String) as List;
    }

    final index = list.indexWhere((item) {
      final map = Map<String, dynamic>.from(item as Map);

      return map[idFieldName]?.toString() == id.toString();
    });

    final safeItem = _makeJsonSafe(toJson(newItem));

    if (index == -1) {
      list.add(safeItem);
    } else {
      list[index] = safeItem;
    }

    await _box.put(key, jsonEncode(list));
  }
  /// حذف item من List محفوظة باستخدام id
  static Future<void> deleteItemFromListById({
    required String key,
    required dynamic id,
    String idFieldName = 'id',
  }) async {
    final data = _box.get(key);

    if (data == null) return;

    final List list = jsonDecode(data as String) as List;

    list.removeWhere((item) {
      final map = Map<String, dynamic>.from(item as Map);

      return map[idFieldName]?.toString() == id.toString();
    });

    await _box.put(key, jsonEncode(list));
  }

  /// تعديل item جوه List محفوظة باستخدام id
  static Future<void> updateItemInListById<T>({
    required String key,
    required dynamic id,
    required T newItem,
    required Map<String, dynamic> Function(T item) toJson,
    String idFieldName = 'id',
  }) async {
    final data = _box.get(key);

    if (data == null) return;

    final List list = jsonDecode(data as String) as List;

    final index = list.indexWhere((item) {
      final map = Map<String, dynamic>.from(item as Map);

      return map[idFieldName]?.toString() == id.toString();
    });

    if (index == -1) return;

    list[index] = _makeJsonSafe(toJson(newItem));

    await _box.put(key, jsonEncode(list));
  }

  /// مسح key معين
  static Future<void> deleteKey(String key) async {
    await _box.delete(key);
  }

  /// مسح كل الكاش الموجود جوه offline_cache
  static Future<void> clearAll() async {
    await _box.clear();
  }

  /// مسح الـ box نفسه من الجهاز
  static Future<void> deleteBoxFromDisk() async {
    if (Hive.isBoxOpen(HiveDBKey.dbName)) {
      await Hive.box(HiveDBKey.dbName).close();
    }

    await Hive.deleteBoxFromDisk(HiveDBKey.dbName);
  }
}