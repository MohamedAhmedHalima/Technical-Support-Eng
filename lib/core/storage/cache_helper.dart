import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:environment/features/auth/login/data/models/login_model.dart';

class CacheHelper {
  static const _userModelKey = 'userModel';
  static const _accessTokenKey = 'accessToken';
  static const _secureStorage = FlutterSecureStorage();

  // static bool isShowInBoarding= true;
  static bool isFirstFireBaseToken= false;
  static bool isOnboardingCompleted = false;
  static bool isDark= false;
  static bool isRememberMe = false;
  static  final ValueNotifier<bool> isDarkNot = ValueNotifier<bool>(false);
  static UserResult? userModel;
// Define a global key
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static  final ValueNotifier<int> countNotification = ValueNotifier<int>(0);

  static  String? accessToken;
  static String? lang;


  static Future<void> setIsFirstFireBaseToken(bool isAdd) async {
    CacheHelper.isFirstFireBaseToken = isAdd;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool("IsFirstFireBaseToken", isAdd);
  }

  static Future<void> getIsFirstFireBaseToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey("IsFirstFireBaseToken")) {
      isFirstFireBaseToken = prefs.getBool("IsFirstFireBaseToken")!;
    }
  }

  // static Future<void> setInBoardingStatus(bool isShow) async {
  //   CacheHelper.isShowInBoarding = isShow;
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   await prefs.setBool("isShowInBoarding", isShow);
  // }

  // static Future<void> getInBoardingStatus() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   if (prefs.containsKey("isShowInBoarding")) {
  //     isShowInBoarding = prefs.getBool("isShowInBoarding")!;
  //   }
  // }


  static Future<bool> setLang(String value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    lang = value;
    return prefs.setString('Lang', value);
  }

  static Future<void> getLang() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    lang = prefs.getString('Lang')??"ar";
  }

  static Future<bool> setThem(bool value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    isDarkNot.value = value;
    isDark = value;
    return prefs.setBool('Them', value);
  }

  static Future<void> getThem() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    isDark = prefs.getBool('Them')??false;
    isDarkNot.value = prefs.getBool('Them')??false;
  }

  static Future<bool> setIsRememberMe(bool value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    isRememberMe = value;
    return prefs.setBool('IsRememberMe', value);
  }

  static Future<bool> setOnboardingCompleted(bool value) async {
    isOnboardingCompleted = value;
    final prefs = await SharedPreferences.getInstance();
    return prefs.setBool('OnboardingCompleted', value);
  }

  static Future<void> getOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    isOnboardingCompleted = prefs.getBool('OnboardingCompleted') ?? false;
  }

  static Future<void> getIsRememberMe() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    isRememberMe = prefs.getBool('IsRememberMe') ?? false;
  }
  // static Future<bool> setToken(String value) async {
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  //   accessToken = value;
  //   return prefs.setString('token', value);
  // }
  //
  // static Future<void> getToken() async {
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  //   if(prefs.getString('token')!=null) {
  //     accessToken = prefs.getString('token');
  //   }
  // }
  //

  static Future<UserResult?> getUserModel() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? result = prefs.getString(_userModelKey);
    if (result != null) {
      userModel = UserResult.fromJson(const JsonDecoder().convert(result));
      accessToken = await _secureStorage.read(key: _accessTokenKey);

      if (accessToken == null && userModel!.token != null) {
        accessToken = userModel!.token;
        await Future.wait([
          _secureStorage.write(key: _accessTokenKey, value: accessToken!),
          prefs.setString(
            _userModelKey,
            const JsonCodec().encode(userModel!.toJson(includeToken: false)),
          ),
        ]);
      }

      userModel!.token = accessToken;
      if (accessToken == null || accessToken!.isEmpty) {
        await deleteUserModel();
        return null;
      }

      return userModel;
    }
    return null;
  }

  static Future<void> saveUserModel(UserResult userM) async {
    userModel = userM;
    accessToken = userM.token;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await Future.wait([
      prefs.setString(
        _userModelKey,
        const JsonCodec().encode(userM.toJson(includeToken: false)),
      ),
      if (accessToken != null)
        _secureStorage.write(key: _accessTokenKey, value: accessToken!)
      else
        _secureStorage.delete(key: _accessTokenKey),
    ]);
  }

  static Future<void> deleteUserModel() async {
    if(accessToken!=null){
      // await FirebaseMessaging.instance.unsubscribeFromTopic(accessToken!);
    }
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await Future.wait([
      prefs.remove(_userModelKey),
      _secureStorage.delete(key: _accessTokenKey),
    ]);
    accessToken = null;
    userModel = null;
  }





}
