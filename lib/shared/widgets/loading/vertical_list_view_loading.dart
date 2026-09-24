// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import 'package:shimmer/shimmer.dart';
//
// import '../../../../../shared/network/local/cache_helper.dart';
// import '../../../../../shared/resources/app_colors.dart';
// class VerticalListViewLoading extends StatefulWidget {
//   final double ? hightContainer;
//   const VerticalListViewLoading({super.key,   this.hightContainer});
//
//   @override
//   State<VerticalListViewLoading> createState() => _VerticalListViewLoadingState();
// }
//
// class _VerticalListViewLoadingState extends State<VerticalListViewLoading> {
//   @override
//   Widget build(BuildContext context) {
//     return  ListView.separated(
//         shrinkWrap: true,
//         itemBuilder: (context, index) =>Shimmer.fromColors(
//             baseColor:  CacheHelper.isDark?AppColors.textColor:  Colors.grey.shade300,
//             highlightColor:  CacheHelper.isDark?AppColors.navColor:  Colors.grey,
//             child: Padding(
//               padding:
//               EdgeInsets.symmetric(horizontal: 20.w),
//               child: Column(
//                 mainAxisAlignment:
//                 MainAxisAlignment.start,
//                 mainAxisSize: MainAxisSize.max,
//                 children: [
//                   Container(
//                     height: 10.0.h,
//                     color:CacheHelper.isDark?AppColors.textColor: Colors.white,
//                   ),
//                   SizedBox(height: 10.h,),
//                   Container(
//                     height: widget.hightContainer?? 190.0.h,
//                     color:CacheHelper.isDark?AppColors.textColor: Colors.white,
//                   ),
//                 ],
//               ),
//             )
//
//
//
//         ) ,
//         separatorBuilder: (context, index) => SizedBox(width: 5.w),
//         itemCount: 10);
//   }
// }
