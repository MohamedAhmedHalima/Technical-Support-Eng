

import 'package:flutter/material.dart';

import 'package:environment/shared/widgets/langs_bottom_sheet.dart';
import 'package:environment/core/storage/cache_helper.dart';

class General{
  static Future<void> selectLanguage(
      BuildContext context,
      void Function(String lang) completation,
      ) async {
    final String? lang = await showModalBottomSheet(
      // backgroundColor:CacheHelper.isDark?Colors.black26: AppColors.gray,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(15.0)),
        ),
        context: context,
        builder: (context) {
          return const LangsBottomSheet();
        });
    if (lang != null) completation(lang);
  }


  String getStringArOrEn({String ? en , String ? ar }){

    if(CacheHelper.lang=="en"){
      return en??"";
    }else{
      if(ar!=null&&ar.isNotEmpty){
        return ar;
      }
      else{
        return en ??"";
      }
    }
  }
  Future<DateTime?> buildShowDatePicker(BuildContext context,
      {DateTime ? firstDate, DateTime ? lastDate}) {
    return showDatePicker(
      context: context,
      firstDate:firstDate?? DateTime(2018, 3, 5),
      lastDate:lastDate?? DateTime.now(),
      initialDate: DateTime.now(),
    );
  }

  // void showWifiConnectionAlert(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     builder: (context) {
  //       return AlertDialog(
  //         title: Text("يرجى الاتصال بشبكة الواي فاي"),
  //         content: Text("يرجى التأكد من أنك متصل بشبكة الواي فاي الخاصة بنا"),
  //         actions: [
  //           TextButton(
  //             onPressed: () =>  CacheHelper.navigatorKey.currentState?.popAndPushNamed('/SSOLLoginScreen'),
  //             child: Text("موافق"),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }

  // Method to fetch device info
  // Future<String?> getDeviceId() async {
  //   var deviceInfo = DeviceInfoPlugin();
  //   if (Platform.isIOS) { // import 'dart:io'
  //     var iosDeviceInfo = await deviceInfo.iosInfo;
  //     return iosDeviceInfo.identifierForVendor; // unique ID on iOS
  //   } else if(Platform.isAndroid) {
  //     var androidDeviceInfo = await deviceInfo.androidInfo;
  //     return const AndroidId().getId(); // unique ID on Android
  //   }
  //   return null;
  // }
  // String  getTextTranslate(String name ,context){
  //   return  AppLocalize.of(context)!.trans(name) ;
  // }
  //
  // snackBar({bool isTrue = true,String title ="",required BuildContext context }){
  //   final overlay = Overlay.of(context);
  //   final overlayEntry = OverlayEntry(
  //     builder: (context) => Positioned(
  //       bottom: 0,
  //       // top: MediaQuery.of(context).size.height - 120,
  //       child: Material(
  //         color: Colors.transparent,
  //         child: Container(
  //           padding: EdgeInsets.only(right: 20.w),
  //           height: 72.h,
  //           width: MediaQuery.of(context).size.width,
  //           // padding: const EdgeInsets.all(8.0),
  //           // margin: const EdgeInsets.symmetric(horizontal: 24.0),
  //           decoration: const BoxDecoration(
  //             color: Colors.white,
  //             // borderRadius: BorderRadius.circular(8.0),
  //           ),
  //           child:Row(
  //             children: [
  //               // SvgPicture.asset(
  //               //   isTrue?AppImages.sTrue:AppImages.wrong,
  //               //   width: 24.0.r,
  //               //   height: 24.0.r,
  //               // ),
  //               SizedBox(width: 8.w,),
  //               BasicText(titleText: title,fontSize: 16.sp,fontWeight: FontWeight.w700,)
  //             ],
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  //
  //   overlay.insert(overlayEntry);
  //   Future.delayed(const Duration(seconds: 2), () {
  //     overlayEntry.remove();
  //   });
  //
  // }
  //   void showCustomPopup(BuildContext context,bool isTrue, String message) {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         content: Container(
  //           padding: EdgeInsets.only(right: 20.w),
  //           // height: 60.h,
  //           width: MediaQuery.of(context).size.width,
  //           // padding: const EdgeInsets.all(8.0),
  //           // margin: const EdgeInsets.symmetric(horizontal: 24.0),
  //           decoration: const BoxDecoration(
  //             color: Colors.white,
  //             // borderRadius: BorderRadius.circular(8.0),
  //           ),
  //           child:Row(
  //             children: [
  //               // SvgPicture.asset(
  //               //   isTrue?AppImages.sTrue:AppImages.wrong,
  //               //   width: 24.0.r,
  //               //   height: 24.0.r,
  //               // ),
  //               SizedBox(width: 8.w,),
  //               BasicText(titleText: message,fontSize: 16.sp,fontWeight: FontWeight.w700,)
  //             ],
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }


  // TableRow buildTableRow({required String keyName,double ?fontSize,int ?maxLines,required String value,Color  ?color,required String icon}) {
  //   return TableRow(
  //       children: [
  //         Row(
  //           children: [
  //             SvgPicture.asset(
  //               icon,
  //               width: 18.0.r,
  //               height: 18.0.r,
  //             ),
  //             SizedBox(width: 8.w,),
  //             BasicText(titleText:keyName,fontSize:fontSize?? 16.sp,fontWeight: FontWeight.w600,color: AppColors.thTextColor),
  //           ],
  //         ),
  //         BasicText(
  //             titleText: value,
  //             fontSize:fontSize?? 16.sp,fontWeight: FontWeight.w600,maxLines: maxLines)
  //       ],
  //       decoration:   const BoxDecoration(
  //         // color: color?? AppColors.simiDarkBlue,
  //       ));
  // }
}

