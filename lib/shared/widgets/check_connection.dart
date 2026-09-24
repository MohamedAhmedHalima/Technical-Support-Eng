// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import 'basic_text.dart';
//
//
// class CheckConnection{
//   static Future<bool> checkNetwork() async {
//     var connectivityResult = await (Connectivity().checkConnectivity());
//     if (connectivityResult == ConnectivityResult.mobile) {
//       print("Connected to mobile network");
//       return true;
//     } else if (connectivityResult == ConnectivityResult.wifi) {
//       print("Connected to wifi network");
//       return true;
//     } else if (connectivityResult == ConnectivityResult.ethernet) {
//       print("Connected to ethernet network");
//       return true;
//     } else if (connectivityResult == ConnectivityResult.vpn) {
//       print("Connected to vpn network");
//       return true;
//     } else if (connectivityResult == ConnectivityResult.none) {
//       print("No network connection");
//       return false;
//     }
//     return false;
//   }
//   static void checkNetworkAndExecute(BuildContext  context) async {
//     bool isConnected = await checkNetwork();
//     if (isConnected) {
//       // showCustomNoConnectionPopup(
//       //   context,"متصل بالانترنت"
//       // );
//       // print("One minute has passed and we have network connection");
//       // هنا يمكنك إضافة الكود المطلوب بعد انتهاء الدقيقة وتأكيد الاتصال بالشبكة
//     } else {
//       showCustomNoConnectionPopup(
//           context,"غير متصل بالانترنت"
//       );
//       // print("One minute has passed but no network connection");
//       // // هنا يمكنك إضافة الكود الذي يتعامل مع حالة عدم وجود اتصال
//     }
//   }
//
//   static void showCustomNoConnectionPopup(BuildContext context, String message) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           content:  BasicText(titleText: message),
//         );
//       },
//     );
//   }
//
// }