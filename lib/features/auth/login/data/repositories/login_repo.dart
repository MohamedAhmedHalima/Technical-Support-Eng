
import 'package:dio/dio.dart';

import 'package:environment/core/network/api_path.dart';
import 'package:environment/core/network/api_client.dart';
import 'package:environment/core/config/app_config.dart';


class LoginRepo {
  LoginRepo(this._apiClient);

  final ApiClient _apiClient;

  Future<Response?> signIn(
      {required String email, required String password}) async {
    final Response<dynamic>? response =
    await _apiClient.post(ApiPaths.logIn, body: <String, dynamic>{
        "emailAddress": email,
        "userName": email,
        "password": password,
        "fcmToken": "string",
        "appVersion": AppConfig.appVersion

    });
    return response;
  }


  Future<Response?> appVersion() async {
    final Response<dynamic>? response = await _apiClient.get(ApiPaths.appVersion);
    return response ;
  }

  //
  // static Future<Response> forgetPasswordCheckOTP(
  //     {
  //       required String otp,
  //       required int id,
  //     }) async {
  //   final Response<dynamic>? response = await ApiService.postApi(
  //     "${ApiPaths.forgetPasswordCheckOTP}?VerifyCode=$otp&UserId=$id",);
  //   return response!;
  // }
  //
  // static Future<Response> changePassword(
  //     {required String password, required int id, required String confirmPassword}) async {
  //   final Response<dynamic>? response = await ApiService.postApi(
  //       "${ ApiPaths.changePassword}?UserId=$id",
  //       body: <String, dynamic>{
  //         "password": password,
  //         "confirmPassword": confirmPassword
  //       }
  //   );
  //
  //   return  response!;
  // }
  //



  // static Future<Response> deleteAccount(
  //     {required int userId,}) async {
  //   final Response<dynamic>? response = await ApiService.deleteApi(
  //     "${ApiPaths.deleteAccount}?UserId=$userId",
  //   );
  //   return response!;
  // }


  // static Future<TokenResponse> refreshToken(
  //     {required String refreshToken}) async {
  //   final Response<dynamic>? response = await ApiService.postApi(
  //     ApiPaths.refreshToken,
  //     body: <String, String>{"refreshToken": refreshToken},
  //   );
  //   return TokenResponse(
  //       json: response!.data, status: response.data['status']!);
  // }



}
