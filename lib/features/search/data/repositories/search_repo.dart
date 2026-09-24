import 'package:dio/dio.dart';

import 'package:environment/core/network/api_path.dart';
import 'package:environment/core/network/api_service.dart';

class SearchRepo {
  static Future<Response?> searchWithText({required String searchText}) async {
    final Response<dynamic>? response =
    await ApiService.postApi(ApiPaths.search,body: {
      // "commercialRegister": searchText,
      "name": searchText
    });
    return response;
  }

}
