import 'dart:io';

class ReportsResponse {
  final String message;
  final int responseCode;
  final List<ReportModel> results;
  final bool status;

  ReportsResponse({
    this.message = "",
    this.responseCode = 0,
    this.results = const [],
    this.status = false,
  });

  factory ReportsResponse.fromJson(Map<String, dynamic> json) {
    return ReportsResponse(
      message: json['message'] ?? "",
      responseCode: json['responseCode'] ?? 0,
      status: json['status'] ?? false,
      results: json['results'] is List
          ? (json['results'] as List)
          .map((e) => ReportModel.fromJson(e))
          .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'responseCode': responseCode,
      'status': status,
      'results': results.map((e) => e.toJson()).toList(),
    };
  }

  /// 🔥 copyWith
  ReportsResponse copyWith({
    String? message,
    int? responseCode,
    List<ReportModel>? results,
    bool? status,
  }) {
    return ReportsResponse(
      message: message ?? this.message,
      responseCode: responseCode ?? this.responseCode,
      results: results ?? this.results,
      status: status ?? this.status,
    );
  }
}


class ReportModel {
  final String cityName;
  final String complaintTypeCategoryName;
  final String complaintTypeName;
  final String details;
  final String districtName;
  final double lat;
  final double lng;
  final String regionName;
  final String reportCode;
  final int reportId;
  final String reporterSource;
  final String sourceName;

  final String? note;
  final int? statusId;
  final List<File>? selectedImage;

  ReportModel({
    this.cityName = "",
    this.complaintTypeCategoryName = "",
    this.complaintTypeName = "",
    this.details = "",
    this.districtName = "",
    this.lat = 0.0,
    this.lng = 0.0,
    this.regionName = "",
    this.reportCode = "",
    this.reportId = 0,
    this.reporterSource = "",
    this.sourceName = "",
    this.note,
    this.statusId,
    this.selectedImage,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return ReportModel(
      cityName: json['cityName'] ?? "",
      complaintTypeCategoryName: json['complaintTypeCategoryName'] ?? "",
      complaintTypeName: json['complaintTypeName'] ?? "",
      details: json['details'] ?? "",
      districtName: json['districtName'] ?? "",
      lat: _parseDouble(json['lat']),
      lng: _parseDouble(json['lng']),
      regionName: json['regionName'] ?? "",
      reportCode: json['reportCode'] ?? "",
      reportId: _parseInt(json['reportId']) ?? 0,
      reporterSource: json['reporterSource'] ?? "",
      sourceName: json['sourceName'] ?? "",

      note: json['note'],
      statusId: _parseInt(json['statusId']),

      selectedImage: json['selectedImage'] is List
          ? (json['selectedImage'] as List)
          .map((path) => File(path.toString()))
          .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cityName': cityName,
      'complaintTypeCategoryName': complaintTypeCategoryName,
      'complaintTypeName': complaintTypeName,
      'details': details,
      'districtName': districtName,
      'lat': lat,
      'lng': lng,
      'regionName': regionName,
      'reportCode': reportCode,
      'reportId': reportId,
      'reporterSource': reporterSource,
      'sourceName': sourceName,

      'note': note,
      'statusId': statusId,

      // File مينفعش يتحفظ JSON، فبنحفظ path فقط
      'selectedImage': selectedImage?.map((file) => file.path).toList(),
    };
  }

  ReportModel copyWith({
    String? cityName,
    String? complaintTypeCategoryName,
    String? complaintTypeName,
    String? details,
    String? districtName,
    double? lat,
    double? lng,
    String? regionName,
    String? reportCode,
    int? reportId,
    String? reporterSource,
    String? sourceName,
    String? note,
    int? statusId,
    List<File>? selectedImage,
  }) {
    return ReportModel(
      cityName: cityName ?? this.cityName,
      complaintTypeCategoryName:
      complaintTypeCategoryName ?? this.complaintTypeCategoryName,
      complaintTypeName: complaintTypeName ?? this.complaintTypeName,
      details: details ?? this.details,
      districtName: districtName ?? this.districtName,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      regionName: regionName ?? this.regionName,
      reportCode: reportCode ?? this.reportCode,
      reportId: reportId ?? this.reportId,
      reporterSource: reporterSource ?? this.reporterSource,
      sourceName: sourceName ?? this.sourceName,
      note: note ?? this.note,
      statusId: statusId ?? this.statusId,
      selectedImage: selectedImage ?? this.selectedImage,
    );
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is ReportModel &&
              runtimeType == other.runtimeType &&
              reportId == other.reportId;

  @override
  int get hashCode => reportId.hashCode;
}