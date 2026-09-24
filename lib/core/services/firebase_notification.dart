// import 'dart:io';
//
//
// import 'package:firebase_messaging/firebase_messaging.dart';
//
// import 'package:environment/core/storage/cache_helper.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:googleapis_auth/auth_io.dart' as auth;
// import 'package:googleapis/servicecontrol/v1.dart' as servicecontrol;
//
//
// class FirebaseNotification {
//   final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
//
//   Future<void> initNotification() async {
//     // Request permission
//     if(Platform.isAndroid)  {
//       await _firebaseMessaging.requestPermission();
//     }else  {
//       await     _firebaseMessaging.requestPermission(
//         alert: true,
//         announcement: false,
//         badge: true,
//         carPlay: false,
//         criticalAlert: false,
//         provisional: false,
//         sound: true,
//       );
//     }
//
//
//     // Handle notification events
//     _firebaseMessaging.getInitialMessage().then((message) {
//       handelMessage(message);
//     });
//     FirebaseMessaging.onMessage.listen((message) {
//       handelMessage(message);
//       print("Foreground message received: ${message.notification?.title}");
//       // Handle the message when the app is in the foreground
//     });
//     FirebaseMessaging.onMessageOpenedApp.listen((message) {
//       handelMessage(message);
//     });
//   }
//
//   void handelMessage(RemoteMessage? message) {
//     if (message == null) return;
//     CacheHelper.countNotification.value++;
//     // CacheHelper.navigatorKey.currentState?.popAndPushNamed(Routes.notificationDesign);
//   }
// }
//
// class NotificationService {
//   static Future<String> getAccessToken() async {
//     final serviceAccountJson = {
//       "type": "service_account",
//       "project_id": "tamp-d12cb",
//       "private_key_id": "e9883f982497cb5548a46a1802b739fa4a4654ae",
//       "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC+Q7W/E+hzMDmV\nzKVd9TIvdWqk0nuPv9qW4+D29d/0Gq9AgFk77Adg1Ec+xNy7j8u0neVEobgDgDm2\nbDGdzc47tkmbx0t7soc9kRdxQsSnJT5uyqZoYnDBTdWoefcE/J0nHCJT9XaOhW5N\ncE6ycR90V0xQWn3IsmsHlDrAuHRi/xal7kftsJDM2nydrXUhqX+QdmVv9dwFMTaA\ns8iJbAidWyFTPGWHScvnHgJ8coCsr3b2HRMlqt4XsR0RR3BEDzVHcne12zxazfYc\nq7eEpKg7DEPyhMgR+HZB+gnsr6qKqnfUTNvcvLKm1t1+Xq6IL/ISET37sgk3SgFt\neXQplGchAgMBAAECggEAF1pgOG/NHDZTGxvfQEUUP9b9m/VpzR8TSWn29tj/AAs2\nb4hRa5Vw4mWryPyIy0y/CBBJT785wtQ+QTHOdTwJkDKznjc8AJbNGrVwVyqG0K01\nmIuvGSjcBh3zl5ZAx4/qCh7d58g9IQknnMGoJybTYYhFiadRwQyFLoz3GSiKwIuw\nOpF1yVZwuZXuLZPuqGiTZ/7Zz2ET/vTQBSl4e0LZ/UMo1B6zgGZx6KuxPxDFXW54\nzOuDIersYTL7heavdF83VPUHzhgC6Y+wY1/XwQjlzdYxUEK1e2qzIkJDKHGMiB7y\nleqC5qLDMNsmSIA0rQ3ccFTJBOfLixsQGg4cQ1HGcQKBgQD5ag4Lg2VSYWpf/dtn\n9PTkeBdzjapWYCq0Wh59W0/VTLlRpch6LmQb++qB4BlRYZY1hgslr/8vy45wqiwm\nXK5gmxKuLVQ7tMrhUoh9nZaAoF4G4s7HZ/G7QGcbHPDCtghm7Bxa+hzGXgf6xHb4\n+LAWcDqgDSWqTRT1yIJW182hcwKBgQDDSdM9eMyDzBnv9Svq641nRBcXHKI7rqyq\n0uZU1OTpms+zL3DgTP8S29/OLQYr6djFVvtk0keM0EsBKAXb8l5LT7A3a8NwHPRh\nMwZ78Xkfn+ZnoPWY2N3p0m23WZbGbMXg4zCa0WLjYrPs69rQgg1eLAwKNc9xiR8s\n1YX/nPIgGwKBgC/gL7n+CuD5WhX7ALa/ypJgiv/fXace5pOgCOI/ON/Uzm3hyM3L\nQeQtQyKTBckdVlwH0vP1CKMAC+OMhtUGTWK14awVf2nGlnsSAKk8KrueDO59cvvL\n9BbhkekecQivMIWxJPBBumxJeHamZ7/63LIx8M7wNx6tlSxoxLwuyIYJAoGAK/YV\ngHQODelHOXZGgaau+T0huYkvmCHVKss5IIWgVloMQXj/fu62SOeINSB7kC0fKCVR\niDux8af+Cm+ZCg9AXNG+iGtQ3o8WED9tST9tlcnoExHv142SPw2otyqKv3ZDAUID\ncgaKrUdN25qocmGkYrulpjLA1P0aMHyMoqMQ+lsCgYEAp22YzqjD1WbuVP4Y+uu7\n9+UqfUJBPUV1mg/MqIFZdfMX792QylfRXSSZE8BWmmTOstTElvjZnvUc2VBSqQPW\nyHgqVeVCVXvVeGyh2MpKkNLdOy7n4W1ADOonM6EpQGbyweaKA0iuk1GOBAV/wGCZ\nKMMzR54AYIDfke0xIY2072Y=\n-----END PRIVATE KEY-----\n",
//       "client_email": "tamnotification@tamp-d12cb.iam.gserviceaccount.com",
//       "client_id": "100502269980319239876",
//       "auth_uri": "https://accounts.google.com/o/oauth2/auth",
//       "token_uri": "https://oauth2.googleapis.com/token",
//       "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
//       "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/tamnotification%40tamp-d12cb.iam.gserviceaccount.com",
//       "universe_domain": "googleapis.com"
//     }
//     ;
//     List<String> scopes = [
//       "https://www.googleapis.com/auth/userinfo.email",
//       "https://www.googleapis.com/auth/firebase.database",
//       "https://www.googleapis.com/auth/firebase.messaging"
//     ];
//     http.Client client = await auth.clientViaServiceAccount(
//       auth.ServiceAccountCredentials.fromJson(serviceAccountJson),
//       scopes,
//     );
//     auth.AccessCredentials credentials =
//     await auth.obtainAccessCredentialsViaServiceAccount(
//         auth.ServiceAccountCredentials.fromJson(serviceAccountJson),
//         scopes,
//         client);
//     client.close();
//     return credentials.accessToken.data;
//   }
//
//   static Future<void> sendNotification(
//       String deviceToken, String title, String body) async {
//     final String accessToken = await getAccessToken();
//     String endpointFCM = 'https://fcm.googleapis.com/v1/projects/servicesapp2024/messages:send';
//     final Map<String, dynamic> message = {
//       "message": {
//         "token": deviceToken,
//         "notification": {"title": title, "body": body},
//         "data": {
//           "route": "serviceScreen",
//         }
//       }
//     };
//
//     final http.Response response = await http.post(
//       Uri.parse(endpointFCM),
//       headers: {
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $accessToken'
//       },
//       body: jsonEncode(message),
//     );
//
//     if (response.statusCode == 200) {
//       print('Notification sent successfully');
//     } else {
//       print('Failed to send notification');
//     }
//   }
// }