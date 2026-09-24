// import 'dart:convert';
// import 'package:firebase_messaging/firebase_messaging.dart';
//
// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter/foundation.dart';
// import '../module/Authentication/settings_bloc/get_token_bloc/get_token_bloc.dart';
// import '../module/Authentication/settings_bloc/post_user_device_tokens_bloc/post_user_device_tokens_bloc.dart';
// import '../shared/general.dart';
// import 'package:environment/core/storage/cache_helper.dart';
// import '../utilities/navigator.dart';
// import 'package:environment/app/routing/routes.dart';
// import '../config/app_config.dart';
// import 'firebase_notification.dart';
//
// class SSOLLoginScreen extends StatefulWidget {
//   final bool? fromLogout;
//
//   const SSOLLoginScreen({super.key, this.fromLogout});
//
//   @override
//   State<SSOLLoginScreen> createState() => _SSOLLoginScreenState();
// }
//
// class _SSOLLoginScreenState extends State<SSOLLoginScreen> {
//   late GetTokenBloc getTokenBloc;
//   late PostUserDeviceTokensBloc _deviceTokensBloc;
//   late WebViewController controller;
//   bool fromLogout = false;
//
//   @override
//   void initState() {
//     super.initState();
//     fromLogout = widget.fromLogout ?? false;
//     getTokenBloc = BlocProvider.of<GetTokenBloc>(context);
//     _deviceTokensBloc = BlocProvider.of<PostUserDeviceTokensBloc>(context);
//     controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setNavigationDelegate(NavigationDelegate(
//         onHttpError: (error) {},
//         onPageStarted: (url) {},
//         onProgress: (progress) {},
//         onPageFinished: (String url) {
//           if (url.contains('code=')) {
//             final code = url.split('code=')[1];
//             if (kDebugMode) {
//               print(code);
//             }
//
//             if (!fromLogout) {
//               // Proceed with login service
//               getTokenBloc.add(GetToken(code: code));
//             } else {
//               // Prevent infinite loop (login and logout)
//               setState(() {
//                 fromLogout = false;
//               });
//
//               // Log the user out by opening the logout URL
//               controller.loadRequest(Uri.parse("https://sso.ndf.gov.sa/adfs/ls/?wa=wsignout1.0"));
//
//               // Redirect to login screen after a delay to avoid infinite loop
//               Future.delayed(Duration(seconds: 2), () {
//                 if (mounted) {
//                   Navigator.pushReplacement(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => SSOLLoginScreen(), // Your empty login screen
//                     ),
//                   );
//                 }
//               });
//             }
//           }
//         },
//       ))
//       ..loadRequest(Uri.parse(AppConfig.ssoUrl));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Tam Login'),
//       ),
//       body: BlocConsumer<PostUserDeviceTokensBloc, PostUserDeviceTokensState>(
//         listener: (context, state) {
//           if (state is PostUserDeviceTokensSuccess) {
//             CacheHelper.setIsFirstFireBaseToken(true).then((v) async {
//               popAllAndPushName(context, Routes.basicBottomNavigationBar);
//             });
//           }
//         },
//         builder: (context, state) {
//           if (state is PostUserDeviceTokensLoading) {
//             return const Expanded(child: Center(child: CircularProgressIndicator()));
//           }
//
//           if (state is PostUserDeviceTokensFailed) {
//             return const Expanded(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [CircularProgressIndicator()],
//               ),
//             );
//           }
//
//           return BlocConsumer<GetTokenBloc, GetTokenState>(
//             listener: (context, state) async {
//               if (state is GetTokenSuccess) {
//                 if (!CacheHelper.isFirstFireBaseToken) {
//                   final deviceId = await General().getDeviceId();
//                   // final token = await FirebaseMessaging.instance.getToken();
//                   final token =await NotificationService.getAccessToken();
//                   if (kDebugMode) {
//                     print('Device ID: $deviceId');
//                     print('FCM Token: $token');
//                     print('Access Token: ${CacheHelper.accessToken}');
//                   }
//
//                   _deviceTokensBloc.add(PostUserDeviceTokens(deviceId: deviceId!, registrationId: token!));
//                 } else {
//                   popAllAndPushName(context, Routes.basicBottomNavigationBar);
//                 }
//               }
//             },
//             builder: (context, state) {
//               if (state is GetTokenLoading) {
//                 return const Expanded(child: Center(child: CircularProgressIndicator()));
//               }
//
//               if (state is GetTokenFailed) {
//                 return const Expanded(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [CircularProgressIndicator()],
//                   ),
//                 );
//               }
//
//               return WebViewWidget(controller: controller);
//             },
//           );
//         },
//       ),
//     );
//   }
// }
