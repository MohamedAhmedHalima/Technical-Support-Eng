import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AppValidator {
  static String? validatorEmail(String value, BuildContext context) {
    const String pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    final RegExp regExp = RegExp(pattern);
    if (value.isEmpty) {
      return 'validation.required'.tr();
    } else if (!regExp.hasMatch(value)) {
      return 'validation.invalidEmail'.tr();
    }
    return null;
  }

  static String? validateArabic(String value, BuildContext context) {
    // Arabic characters Unicode range
    const String arabicPattern = r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF\uFB50-\uFDFF\uFE70-\uFEFF]';
    final RegExp regExp = RegExp(arabicPattern);

    if (value.isEmpty) {
      return 'validation.required'.tr();
    } else if (!regExp.hasMatch(value)) {
      return 'validation.arabicOnly'.tr();
    }
    return null;
  }

  static String? validatorPassword(String value, BuildContext context) {
    if (value.isEmpty) {
      return 'validation.required'.tr();
    }
    if (value.length < 6) {
      return 'validation.passwordMinLength'.tr();
    }
    return null;
  }

  static String? validatorPhoneNumber(String value, BuildContext context, int length) {
    if (value.isEmpty) {
      return 'validation.required'.tr();
    }
    if (value.length != length) {
      return 'validation.phoneLength'.tr(
        namedArgs: {'length': length.toString()},
      );
    }
    return null;
  }

  static String? validatorConfirmPassword(
      String confirm, String? password, BuildContext context) {
    if (confirm.isEmpty) {
      return 'validation.required'.tr();
    } else if (password != confirm) {
      return 'validation.passwordMismatch'.tr();
    }
    return null;
  }

  static String? validatorEmpty(String value, BuildContext context) {
    if (value.isEmpty) {
      return 'validation.required'.tr();
    }
    return null;
  }
  static String? validatorItemLength(int value, BuildContext context) {
    if (value<100) {
      return 'validation.minimumValue'.tr(
        namedArgs: const {'minimum': '100'},
      );
    }
    return null;
  }
}
