//
// import '../../../../../../../module/page/tabs/shared_desigen/app_bar.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter/material.dart';
//
// import '../../../../../shared/components/basic_elevated_button.dart';
// import '../../../../../shared/components/basic_text.dart';
// import '../../../../../shared/network/local/cache_helper.dart';
// import '../../../../../shared/resources/app_colors.dart';
// import 'bloc/get_all_notification_bloc/get_all_notification_bloc.dart';
// import 'module/get_all_notification_card.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// class NotificationDesign extends StatefulWidget {
//   const NotificationDesign({Key? key}) : super(key: key);
//
//   @override
//   State<NotificationDesign> createState() => _NotificationDesignState();
// }
//
// class _NotificationDesignState extends State<NotificationDesign> {
//   late GetAllNotificationBloc _allNotificationBloc;
//   @override
//   void initState() {
//     // TODO: implement initState
//     CacheHelper.countNotification.value=0;
//
//     _allNotificationBloc =BlocProvider.of<GetAllNotificationBloc>(context);
//     _allNotificationBloc.add(GetAllNotification());
//     super.initState();
//   }
//   void _showBottomSheet(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
//       ),
//       builder: (context) => Padding(
//         padding: EdgeInsets.all(16.r),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             BasicElevatedButton(
//                 onTap: () {},
//                 buttonText: "Mark all as read",
//                 textColor: AppColors.black,
//                 color: AppColors.white,
//                 borderColor: AppColors.white,
//                 radius: 0),
//             SizedBox(
//               height: 3.h,
//             ),
//             BasicElevatedButton(
//                 onTap: () {},
//                 buttonText: "Settings",
//                 textColor: AppColors.black,
//                 color: AppColors.white,
//                 borderColor: AppColors.white,
//                 radius: 0)
//           ],
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         // backgroundColor: AppColors.white,
//         appBar: secondAppBar(title: "Notifications", context: context,),
//         // appBar: AppBar(
//         //     actions: [
//         //       Icon(
//         //         Icons.more_horiz,
//         //         size: 24.r,
//         //         color: AppColors.menuTextColor2,
//         //       ),
//         //       SizedBox(
//         //         width: 16.w,
//         //       )
//         //     ],
//         //     leading: InkWell(
//         //       onTap: () => popAllAndPushName(context,Routes.basicBottomNavigationBar),
//         //       child: Icon(Icons.arrow_back, color: AppColors.black),
//         //     ),
//         //
//         //     backgroundColor: AppColors.white,
//         //     centerTitle: true,
//         //     elevation: 0,
//         //     title: BasicText(
//         //       titleText: "Notifications",
//         //       fontSize: 18.sp,
//         //       fontWeight: FontWeight.w400,
//         //       fontFamily: "Cairo-Regular",
//         //     )),
//         body: Padding(
//           padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
//           child: BlocBuilder<GetAllNotificationBloc,GetAllNotificationState>(
//             builder:(context,state){
//               if(state is GetAllNotificationSuccess){
//                 return state.model.result!.data!.isNotEmpty?ListView.separated(itemBuilder: (context, index)=>InkWell(
//                   // onTap: () => _showBottomSheet(context),
//                   child: GetAllNotificationCard(model: state.model.result!.data![index],),
//                 ), separatorBuilder: (context,index)=>SizedBox(height: 0.h,), itemCount: state.model.result!.data!.length):Center(child: BasicText(titleText: "Empty List",color: AppColors.hintColor,));
//               }else{
//                 return const Center(child: CircularProgressIndicator(),);
//               }
//             }
//           ),
//         ));
//   }
// }
