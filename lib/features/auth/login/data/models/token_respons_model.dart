class TokenResponseModel {
  String? message;
  bool? success;
  String? errorCode;
  TokenResponse? result;
  bool? isActive;

  TokenResponseModel(
      {this.message, this.success, this.errorCode, this.result, this.isActive});

  TokenResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    success = json['success'];
    errorCode = json['errorCode'];
    result =
    json['result'] != null ? TokenResponse.fromJson(json['result']) : null;
    isActive = json['isActive'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['success'] = success;
    data['errorCode'] = errorCode;
    if (result != null) {
      data['result'] = result!.toJson();
    }
    data['isActive'] = isActive;
    return data;
  }
}

class TokenResponse {
  String? tokenType;
  int? expiresIn;
  String? resource;
  String? refreshToken;
  int? refreshTokenExpiresIn;
  String? scope;
  String? idToken;
  String? error;
  String? errorDescription;

  TokenResponse(
      {this.tokenType,
        this.expiresIn,
        this.resource,
        this.refreshToken,
        this.refreshTokenExpiresIn,
        this.scope,
        this.idToken,
        this.error,
        this.errorDescription});

  TokenResponse.fromJson(Map<String, dynamic> json) {
    tokenType = json['token_type'];
    expiresIn = json['expires_in'];
    resource = json['resource'];
    refreshToken = json['refresh_token'];
    refreshTokenExpiresIn = json['refresh_token_expires_in'];
    scope = json['scope'];
    idToken = json['id_token'];
    error = json['error'];
    errorDescription = json['error_description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['token_type'] = tokenType;
    data['expires_in'] = expiresIn;
    data['resource'] = resource;
    data['refresh_token'] = refreshToken;
    data['refresh_token_expires_in'] = refreshTokenExpiresIn;
    data['scope'] = scope;
    data['id_token'] = idToken;
    data['error'] = error;
    data['error_description'] = errorDescription;
    return data;
  }
}
