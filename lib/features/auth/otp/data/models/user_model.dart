// class UserModel {
//   String? accessToken;
//   String? tokenType;
//   int? expiresIn;
//   String? resource;
//   String? refreshToken;
//   int? refreshTokenExpiresIn;
//   String? scope;
//   String? idToken;
//
//   UserModel(
//       {this.accessToken,
//         this.tokenType,
//         this.expiresIn,
//         this.resource,
//         this.refreshToken,
//         this.refreshTokenExpiresIn,
//         this.scope,
//         this.idToken});
//
//   UserModel.fromJson(Map<String, dynamic> json) {
//     accessToken = json['access_token'];
//     tokenType = json['token_type'];
//     expiresIn = json['expires_in'];
//     resource = json['resource'];
//     refreshToken = json['refresh_token'];
//     refreshTokenExpiresIn = json['refresh_token_expires_in'];
//     scope = json['scope'];
//     idToken = json['id_token'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['access_token'] = this.accessToken;
//     data['token_type'] = this.tokenType;
//     data['expires_in'] = this.expiresIn;
//     data['resource'] = this.resource;
//     data['refresh_token'] = this.refreshToken;
//     data['refresh_token_expires_in'] = this.refreshTokenExpiresIn;
//     data['scope'] = this.scope;
//     data['id_token'] = this.idToken;
//     return data;
//   }
// }
