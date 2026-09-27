
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import 'package:environment/core/theme/app_colors.dart';
import 'package:environment/core/theme/app_constances.dart';

import '../../core/storage/cache_helper.dart';


class LangsBottomSheet extends StatefulWidget {
  const LangsBottomSheet({super.key});

  @override
  State<LangsBottomSheet> createState() => _LangsBottomSheetState();
}

class _LangsBottomSheetState extends State<LangsBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListView.builder(
        shrinkWrap: true,
        primary: false,
        itemCount: AppConstance.appLangs.length,
        itemBuilder: (BuildContext context, int index) {
          return InkWell(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: kElevationToShadow[1],
                  border: Border.all(
                      color: AppColors.borderColor,
                      width: .3
                  ),
                    color: CacheHelper.isDark
                        ? AppColors.surfaceDark
                        : AppColors.backgroundLight,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Center(
                    child: Text(AppConstance.appLangs[index].toString().tr(),
                      style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,

                          color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            onTap: () {
              Navigator.pop(context, AppConstance.appLangs[index]);
              // RestartWidget.restartApp(context);

            }
          );
        },
      ),
    );
  }
}
