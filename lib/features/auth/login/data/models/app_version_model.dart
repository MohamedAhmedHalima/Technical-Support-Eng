class AppVersionModel {
  String? appVersion;
  String? downloadUrl;

  AppVersionModel({
    this.appVersion,
    this.downloadUrl,
  });

  factory AppVersionModel.fromJson(Map<String, dynamic> json) {
    return AppVersionModel(
      appVersion: json['appVersion'],
      downloadUrl: json['downloadUrl'],
    );
  }

  Map<String, dynamic> toJson() => {
    "appVersion": appVersion,
    "downloadUrl": downloadUrl,
  };

  AppVersionModel copyWith({
    String? appVersion,
    String? downloadUrl,
  }) {
    return AppVersionModel(
      appVersion: appVersion ?? this.appVersion,
      downloadUrl: downloadUrl ?? this.downloadUrl,
    );
  }
}