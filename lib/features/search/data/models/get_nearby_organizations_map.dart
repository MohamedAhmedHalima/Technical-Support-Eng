class GetNearbyOrganizationsMapResponse {
  String? message;
  int? responseCode;
  List<NearByOrganization>? organizationsList;
  bool? status;

  GetNearbyOrganizationsMapResponse({
    this.message,
    this.responseCode,
    this.organizationsList,
    this.status,
  });

  factory GetNearbyOrganizationsMapResponse.fromJson(Map<String, dynamic> json) {
    return GetNearbyOrganizationsMapResponse(
      message: json['message'],
      responseCode: json['responseCode'],
      organizationsList: json['results'] != null
          ? (json['results'] as List)
          .map((i) => NearByOrganization.fromJson(i))
          .toList()
          : null,
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'responseCode': responseCode,
      'status': status,
      'results': organizationsList?.map((v) => v.toJson()).toList(),
    };
  }

  /// 🔥 copyWith
  GetNearbyOrganizationsMapResponse copyWith({
    String? message,
    int? responseCode,
    List<NearByOrganization>? organizationsList,
    bool? status,
  }) {
    return GetNearbyOrganizationsMapResponse(
      message: message ?? this.message,
      responseCode: responseCode ?? this.responseCode,
      organizationsList: organizationsList ?? this.organizationsList,
      status: status ?? this.status,
    );
  }
}
class NearByOrganization {
  double? distance;
  int? id;
  double? latitude;
  double? longitude;
  String? organizationCode;
  String? organizationName;

  NearByOrganization({
    this.distance,
    this.id,
    this.latitude,
    this.longitude,
    this.organizationCode,
    this.organizationName,
  });

  factory NearByOrganization.fromJson(Map<String, dynamic> json) {
    return NearByOrganization(
      distance: (json['distance'] as num?)?.toDouble(),
      id: json['id'],
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      organizationCode: json['organizationCode'],
      organizationName: json['organizationName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'distance': distance,
      'id': id,
      'latitude': latitude,
      'longitude': longitude,
      'organizationCode': organizationCode,
      'organizationName': organizationName,
    };
  }

  /// 🔥 copyWith
  NearByOrganization copyWith({
    double? distance,
    int? id,
    double? latitude,
    double? longitude,
    String? organizationCode,
    String? organizationName,
  }) {
    return NearByOrganization(
      distance: distance ?? this.distance,
      id: id ?? this.id,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      organizationCode: organizationCode ?? this.organizationCode,
      organizationName: organizationName ?? this.organizationName,
    );
  }
}