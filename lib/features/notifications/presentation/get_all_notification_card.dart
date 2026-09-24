import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';

import 'package:environment/shared/widgets/basic_text.dart';
import 'package:environment/core/theme/app_fonts.dart';
import 'package:environment/core/theme/app_images.dart';
import 'package:environment/features/notifications/data/models/get_all_notification_list.dart';

class GetAllNotificationCard extends StatefulWidget {
  final AllNotificationData model;
  const GetAllNotificationCard({super.key, required this.model});

  @override
  State<GetAllNotificationCard> createState() => _GetAllNotificationCardState();
}

class _GetAllNotificationCardState extends State<GetAllNotificationCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      child: Container(
        padding: EdgeInsets.all(10.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(8.r)),
          // border: Border.all(
          //   color: AppColors.iconBorderColor,
          // )
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(AppImages.notifyType, height: 40.r, width: 40.r),
            SizedBox(width: 8.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // BasicText(
                  //   titleText: "just now",
                  //   fontSize: 10.sp,
                  //   fontFamily: "Cairo-Regular",
                  //   fontWeight: FontWeight.w400,
                  //   color: AppColors.navColor,
                  // ),
                  BasicText(
                    titleText: widget.model.message ?? "",
                    fontSize: 14.sp,
                    fontFamily: AppFonts.family,
                    fontWeight: FontWeight.w400,
                    overflow: TextOverflow.visible,
                    maxLines: 2,
                  ),
                ],
              ),
            ),
            // InkWell(
            //   child: Icon(
            //     Icons.more_horiz,
            //     size: 24.r,
            //     color: AppColors.menuTextColor2,
            //   ),
            // )
          ],
        ),
      ),
    );
  }
}
