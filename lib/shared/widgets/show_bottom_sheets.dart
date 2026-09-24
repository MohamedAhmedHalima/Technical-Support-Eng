// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import 'package:attendance/module/page/tabs/shared_desigen/qr_bottom_sheet.dart';
// import 'package:flutter/material.dart';
//
// import '../../module/page/tabs/shared_desigen/verification_employee_bottom_sheet.dart';
//
// class ShowBottomSheets {
//
//   // static selectLanguage(
//   //     BuildContext context,
//   //     void Function(String lang) completation,
//   //     ) async {
//   //   final String? lang = await showModalBottomSheet(
//   //       shape: const RoundedRectangleBorder(
//   //         borderRadius: BorderRadius.vertical(top: Radius.circular(15.0)),
//   //       ),
//   //       context: context,
//   //       builder: (context) {
//   //         return const LangsBottomSheet();
//   //       });
//   //   if (lang != null) completation(lang);
//   // }
//   //
//
//
//
//   static showQR(
//       {
//       required BuildContext context,
//    required QrModel model,
//   }) async {
//      await showModalBottomSheet(
//         shape:   RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(16.0.r)),
//         ),
//         context: context,
//          isScrollControlled: true,
//           builder: (context) {
//           return  QRBottomSheet( model: model, onClose: () {
//             Navigator.pop(context);
//           },);
//         });
//   }
//
//
//   static verificationEmployee(
//       {
//       required BuildContext context,
//    required QrModel model,
//   }) async {
//      await showModalBottomSheet(
//         shape:   RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(16.0.r)),
//         ),
//         context: context,
//          isScrollControlled: true,
//           builder: (context) {
//           return  VerificationEmployeeBottomSheet( model: model, onClose: () {
//             Navigator.pop(context);
//           },);
//         });
//   }
//
// }